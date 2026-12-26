#include "Registry.h"
#include <QDateTime>

namespace {
enum Status { Registered, Examined, Assigned };

enum Criterion { Specialty, OpenSlots, Branch };

enum Fitness { Fit, MinorLimits, Limited, Temporary, Unfit };
} // namespace

QString Registry::examine(const QVariantMap &fields) {
    const int person = fields["id"].toInt();
    const int doctor = fields["doctor_id"].toInt();
    const int fitness = fields.value("partial_fitness", -1).toInt();
    const auto conclusion = fields["conclusion"].toString();
    require(doctor && fitness >= Fit && fitness <= Unfit && !conclusion.trimmed().isEmpty(),
            "Заполните врача, категорию и заключение.");

    const auto status = db.scalar("SELECT status FROM conscript_rows WHERE id=?", {person});
    require(status.isValid(), "Призывник не найден.");
    require(db.scalar("SELECT 1 FROM doctor_rows WHERE id=?", {doctor}).isValid(), "Врач не найден.");
    require(status.toInt() != Assigned,
            "Нельзя менять осмотры у распределённого призывника. Сначала отмените распределение.");

    const int previous =
        db.scalar("SELECT id FROM examination_rows WHERE conscript_id=? AND doctor_id=?", {person, doctor})
            .toInt();
    db.saveRecord("examination", previous,
                  {{"conscript_id", person},
                   {"doctor_id", doctor},
                   {"exam_date", QDateTime::currentSecsSinceEpoch()},
                   {"partial_fitness", fitness},
                   {"conclusion", conclusion}});

    // Строгость В выше Г, хотя в базе у В меньший индекс.
    const auto strictest = db.scalar(R"(
        SELECT partial_fitness FROM examination_rows
        WHERE conscript_id=?
        ORDER BY CASE partial_fitness WHEN 2 THEN 3 WHEN 3 THEN 2 ELSE partial_fitness END DESC
        LIMIT 1)",
                                     {person});
    db.query("UPDATE conscript_rows SET status=?, fitness=? WHERE id=?", {int(Examined), strictest, person});
    return "Осмотр зарегистрирован.";
}

QString Registry::assign(const QVariantMap &fields) {
    const int person = fields["id"].toInt();
    const int employee = fields["employee_id"].toInt();
    const auto criterion = static_cast<Criterion>(fields.value("criterion", int(OpenSlots)).toInt());
    const int branch = fields.value("branch", -1).toInt();
    const auto order = fields["order_number"].toString().trimmed();

    require(criterion != Branch || (branch >= 0 && branch < 5),
            "Для критерия по роду войск укажите род войск.");
    auto row = db.query("SELECT status,fitness,specialty_code FROM conscript_rows WHERE id=?", {person});
    require(row.next(), "Призывник не найден.");
    const auto fitness = row.value("fitness");
    const bool eligible = !fitness.isNull() && (fitness.toInt() == Fit || fitness.toInt() == MinorLimits);
    require(row.value("status").toInt() == Examined && eligible, "Призывник не допускается к распределению.");
    require(db.scalar("SELECT 1 FROM employee_rows WHERE id=?", {employee}).isValid(),
            "Сотрудник не найден.");
    require(!order.isEmpty(), "Номер приказа обязателен.");
    require(!db.scalar("SELECT 1 FROM assignment_rows WHERE conscript_id=?", {person}).isValid(),
            "У призывника уже есть действующее распределение.");

    auto posts = db.query(R"(
        SELECT p.id, p.post_title, p.specialty_code,
               p.slot_count - COUNT(a.id) AS available
        FROM post_rows p
        JOIN unit_rows u ON u.id=p.unit_id
        LEFT JOIN assignment_rows a ON a.post_id=p.id
        WHERE (? OR p.accepts_minor_limits) AND (? OR u.branch=?)
        GROUP BY p.id
        HAVING available > 0
        ORDER BY available DESC, p.id)",
                          {fitness.toInt() == Fit, criterion != Branch, branch});
    require(posts.next(), "Нет подходящих свободных мест.");
    if (criterion == Specialty) {
        const auto code = row.value("specialty_code").toString().trimmed();
        const QString noMatch = "Не удалось подобрать место по выбранному критерию.";
        require(!code.isEmpty(), noMatch);
        while (posts.value("specialty_code").toString() != code)
            require(posts.next(), noMatch);
    }
    db.saveRecord("assignment", 0,
                  {{"conscript_id", person},
                   {"employee_id", employee},
                   {"post_id", posts.value("id")},
                   {"assigned_on", QDateTime::currentSecsSinceEpoch()},
                   {"order_number", order}});
    db.query("UPDATE conscript_rows SET status=? WHERE id=?", {int(Assigned), person});
    return "Призывник распределён на место «" + posts.value("post_title").toString() + "».";
}

QString Registry::cancel(int id) {
    const auto removed = db.query("DELETE FROM assignment_rows WHERE conscript_id=?", {id});
    require(removed.numRowsAffected() == 1, "Распределение не найдено.");
    db.query("UPDATE conscript_rows SET status=? WHERE id=?", {int(Examined), id});
    return "Распределение отменено.";
}
