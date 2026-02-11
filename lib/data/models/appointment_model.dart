import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import '../../core/enums/appointment_status.dart';
import '../../core/enums/treatment_type.dart';

class AppointmentModel extends Equatable {
  final String id;
  final String patientId;
  final String patientName;
  final String dentistId;
  final String dentistName;
  final DateTime dateTime;
  final int durationMinutes;
  final TreatmentType treatmentType;
  final AppointmentStatus status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AppointmentModel({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.dentistId,
    required this.dentistName,
    required this.dateTime,
    this.durationMinutes = 30,
    required this.treatmentType,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AppointmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppointmentModel(
      id: doc.id,
      patientId: data['patientId'] ?? '',
      patientName: data['patientName'] ?? '',
      dentistId: data['dentistId'] ?? '',
      dentistName: data['dentistName'] ?? '',
      dateTime: (data['dateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      durationMinutes: data['durationMinutes'] ?? 30,
      treatmentType: TreatmentType.values.firstWhere(
            (e) => e.name == data['treatmentType'],
        orElse: () => TreatmentType.checkup,
      ),
      status: AppointmentStatus.values.firstWhere(
            (e) => e.name == data['status'],
        orElse: () => AppointmentStatus.scheduled,
      ),
      notes: data['notes'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'patientId': patientId,
      'patientName': patientName,
      'dentistId': dentistId,
      'dentistName': dentistName,
      'dateTime': Timestamp.fromDate(dateTime),
      'durationMinutes': durationMinutes,
      'treatmentType': treatmentType.name,
      'status': status.name,
      'notes': notes,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  AppointmentModel copyWith({
    String? id,
    String? patientId,
    String? patientName,
    String? dentistId,
    String? dentistName,
    DateTime? dateTime,
    int? durationMinutes,
    TreatmentType? treatmentType,
    AppointmentStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      dentistId: dentistId ?? this.dentistId,
      dentistName: dentistName ?? this.dentistName,
      dateTime: dateTime ?? this.dateTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      treatmentType: treatmentType ?? this.treatmentType,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, patientId, dateTime, status];
}