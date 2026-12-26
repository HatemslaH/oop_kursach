import 'package:flutter_test/flutter_test.dart';
import 'package:oop_kursach/application/strategies/match_by_branch.dart';
import 'package:oop_kursach/application/strategies/match_by_open_slots.dart';
import 'package:oop_kursach/application/strategies/match_by_specialty.dart';
import 'package:oop_kursach/domain/entities/conscript.dart';
import 'package:oop_kursach/domain/entities/service_post.dart';
import 'package:oop_kursach/domain/enums/service_branch.dart';

void main() {
  final conscript = Conscript(
    id: 1,
    lastName: 'X',
    firstName: 'Y',
    middleName: '',
    birthDate: DateTime(2004, 1, 1),
    address: '',
    education: '',
    specialtyCode: 'водитель',
  );

  test('MatchBySpecialty — совпадение ВУС и max openSlots', () {
    final posts = [
      ServicePost(
        id: 1,
        unitId: 1,
        postTitle: 'a',
        specialtyCode: 'водитель',
        acceptsMinorLimits: true,
        slotCount: 2,
        assignedCount: 1,
      ),
      ServicePost(
        id: 2,
        unitId: 1,
        postTitle: 'b',
        specialtyCode: 'водитель',
        acceptsMinorLimits: true,
        slotCount: 3,
        assignedCount: 0,
      ),
    ];
    final picked = MatchBySpecialty().select(conscript, posts);
    expect(picked?.id, 2);
  });

  for (final strategy in [MatchByOpenSlots(), MatchByBranch(branch: ServiceBranch.navy)]) {
    test('${strategy.runtimeType} выбирает меньший ID при равном числе свободных мест', () {
      final posts = [
        ServicePost(
          id: 5,
          unitId: 1,
          postTitle: 'a',
          specialtyCode: 'x',
          acceptsMinorLimits: true,
          slotCount: 2,
          assignedCount: 0,
        ),
        ServicePost(
          id: 2,
          unitId: 1,
          postTitle: 'b',
          specialtyCode: 'y',
          acceptsMinorLimits: true,
          slotCount: 2,
          assignedCount: 0,
        ),
      ];
      final picked = strategy.select(conscript, posts);
      expect(picked?.id, 2);
      expect(posts.map((post) => post.id), [5, 2]);
    });

    test('${strategy.runtimeType} возвращает null для пустого списка', () {
      expect(strategy.select(conscript, []), isNull);
    });
  }
}
