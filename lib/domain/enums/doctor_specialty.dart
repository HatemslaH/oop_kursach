enum DoctorSpecialty { therapist, surgeon, neurologist, psychiatrist, ophthalmologist, otolaryngologist, dentist }

extension DoctorSpecialtyDisplay on DoctorSpecialty {
  String get label => switch (this) {
    DoctorSpecialty.therapist => 'Терапевт',
    DoctorSpecialty.surgeon => 'Хирург',
    DoctorSpecialty.neurologist => 'Невролог',
    DoctorSpecialty.psychiatrist => 'Психиатр',
    DoctorSpecialty.ophthalmologist => 'Офтальмолог',
    DoctorSpecialty.otolaryngologist => 'Отоларинголог',
    DoctorSpecialty.dentist => 'Стоматолог',
  };
}
