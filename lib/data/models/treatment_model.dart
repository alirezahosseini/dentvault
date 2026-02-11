import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import '../../core/enums/treatment_type.dart';

class TreatmentModel extends Equatable {
  final String id;
  final String patientId;
  final String dentistId;
  final String dentistName;
  final TreatmentType type;
  final List<int> teethInvolved;
  final String description;
  final String? diagnosis;
  final String? prescription;
  final double cost;
  final List<String> beforeImages;
  final List<String> afterImages;
  final List<String> xrayImages;
  final String? notes;
  final DateTime treatmentDate;
  final DateTime? nextFollowUp;
  final DateTime createdAt;
  final bool isCompleted;

  const TreatmentModel({
    required this.id,
    required this.patientId,
    required this.dentistId,
    required this.dentistName,
    required this.type,
    required this.teethInvolved,
    required this.description,
    this.diagnosis,
    this.prescription,
    required this.cost,
    this.beforeImages = const [],
    this.afterImages = const [],
    this.xrayImages = const [],
    this.notes,
    required this.treatmentDate,
    this.nextFollowUp,
    required this.createdAt,
    this.isCompleted = false,
  });

  factory TreatmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TreatmentModel(
      id: doc.id,
      patientId: data['patientId'] ?? '',
      dentistId: data['dentistId'] ?? '',
      dentistName: data['dentistName'] ?? '',
      type: TreatmentType.values.firstWhere(
            (e) => e.name == data['type'],
        orElse: () => TreatmentType.other,
      ),
      teethInvolved: List<int>.from(data['teethInvolved'] ?? []),
      description: data['description'] ?? '',
      diagnosis: data['diagnosis'],
      prescription: data['prescription'],
      cost: (data['cost'] ?? 0).toDouble(),
      beforeImages: List<String>.from(data['beforeImages'] ?? []),
      afterImages: List<String>.from(data['afterImages'] ?? []),
      xrayImages: List<String>.from(data['xrayImages'] ?? []),
      notes: data['notes'],
      treatmentDate: (data['treatmentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      nextFollowUp: (data['nextFollowUp'] as Timestamp?)?.toDate(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isCompleted: data['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'patientId': patientId,
      'dentistId': dentistId,
      'dentistName': dentistName,
      'type': type.name,
      'teethInvolved': teethInvolved,
      'description': description,
      'diagnosis': diagnosis,
      'prescription': prescription,
      'cost': cost,
      'beforeImages': beforeImages,
      'afterImages': afterImages,
      'xrayImages': xrayImages,
      'notes': notes,
      'treatmentDate': Timestamp.fromDate(treatmentDate),
      'nextFollowUp': nextFollowUp != null ? Timestamp.fromDate(nextFollowUp!) : null,
      'createdAt': Timestamp.fromDate(createdAt),
      'isCompleted': isCompleted,
    };
  }

  TreatmentModel copyWith({
    String? id,
    String? patientId,
    String? dentistId,
    String? dentistName,
    TreatmentType? type,
    List<int>? teethInvolved,
    String? description,
    String? diagnosis,
    String? prescription,
    double? cost,
    List<String>? beforeImages,
    List<String>? afterImages,
    List<String>? xrayImages,
    String? notes,
    DateTime? treatmentDate,
    DateTime? nextFollowUp,
    DateTime? createdAt,
    bool? isCompleted,
  }) {
    return TreatmentModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      dentistId: dentistId ?? this.dentistId,
      dentistName: dentistName ?? this.dentistName,
      type: type ?? this.type,
      teethInvolved: teethInvolved ?? this.teethInvolved,
      description: description ?? this.description,
      diagnosis: diagnosis ?? this.diagnosis,
      prescription: prescription ?? this.prescription,
      cost: cost ?? this.cost,
      beforeImages: beforeImages ?? this.beforeImages,
      afterImages: afterImages ?? this.afterImages,
      xrayImages: xrayImages ?? this.xrayImages,
      notes: notes ?? this.notes,
      treatmentDate: treatmentDate ?? this.treatmentDate,
      nextFollowUp: nextFollowUp ?? this.nextFollowUp,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [id, patientId, type, treatmentDate];
}