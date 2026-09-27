enum DoctorSpecialty { therapist, surgeon, neurologist, psychiatrist, ophthalmologist, otolaryngologist, dentist }

extension DoctorSpecialtyDisplay on DoctorSpecialty {
  String get label {
    switch (this) {
      case DoctorSpecialty.therapist:
        return 'Терапевт';
      case DoctorSpecialty.surgeon:
        return 'Хирург';
      case DoctorSpecialty.neurologist:
        return 'Невролог';
      case DoctorSpecialty.psychiatrist:
        return 'Психиатр';
      case DoctorSpecialty.ophthalmologist:
        return 'Офтальмолог';
      case DoctorSpecialty.otolaryngologist:
        return 'Отоларинголог';
      case DoctorSpecialty.dentist:
        return 'Стоматолог';
    }
  }
}
