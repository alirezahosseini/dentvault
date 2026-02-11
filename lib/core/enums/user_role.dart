enum UserRole {
  admin,
  dentist,
  assistant,
  patient;

  String get displayName {
    switch (this) {
      case UserRole.admin:
        return 'Administrator';
      case UserRole.dentist:
        return 'Dentist';
      case UserRole.assistant:
        return 'Assistant';
      case UserRole.patient:
        return 'Patient';
    }
  }

  bool get isStaff => this == admin || this == dentist || this == assistant;
}