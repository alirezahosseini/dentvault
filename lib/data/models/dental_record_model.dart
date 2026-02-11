import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import '../../core/enums/tooth_condition.dart';

class DentalRecordModel extends Equatable {
  final String id;
  final String patientId;
  final Map<int, ToothRecord> teethRecords;
  final DateTime lastUpdated;
  final String updatedBy;

  const DentalRecordModel({
    required this.id,
    required this.patientId,
    required this.teethRecords,
    required this.lastUpdated,
    required this.updatedBy,
  });

  factory DentalRecordModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final teethData = data['teethRecords'] as Map<String, dynamic>? ?? {};
    final Map<int, ToothRecord> teeth = {};
    teethData.forEach((key, value) {
      teeth[int.parse(key)] = ToothRecord.fromMap(value as Map<String, dynamic>);
    });

    return DentalRecordModel(
      id: doc.id,
      patientId: data['patientId'] ?? '',
      teethRecords: teeth,
      lastUpdated: (data['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedBy: data['updatedBy'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    final Map<String, dynamic> teethData = {};
    teethRecords.forEach((key, value) {
      teethData[key.toString()] = value.toMap();
    });

    return {
      'patientId': patientId,
      'teethRecords': teethData,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
      'updatedBy': updatedBy,
    };
  }

  DentalRecordModel copyWith({
    String? id,
    String? patientId,
    Map<int, ToothRecord>? teethRecords,
    DateTime? lastUpdated,
    String? updatedBy,
  }) {
    return DentalRecordModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      teethRecords: teethRecords ?? this.teethRecords,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  @override
  List<Object?> get props => [id, patientId, teethRecords, lastUpdated];
}

class ToothRecord extends Equatable {
  final int toothNumber;
  final ToothCondition condition;
  final String? notes;
  final List<String> imageUrls;
  final DateTime lastUpdated;

  const ToothRecord({
    required this.toothNumber,
    required this.condition,
    this.notes,
    this.imageUrls = const [],
    required this.lastUpdated,
  });

  factory ToothRecord.fromMap(Map<String, dynamic> map) {
    return ToothRecord(
      toothNumber: map['toothNumber'] ?? 0,
      condition: ToothCondition.values.firstWhere(
            (e) => e.name == map['condition'],
        orElse: () => ToothCondition.healthy,
      ),
      notes: map['notes'],
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      lastUpdated: (map['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'toothNumber': toothNumber,
      'condition': condition.name,
      'notes': notes,
      'imageUrls': imageUrls,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  @override
  List<Object?> get props => [toothNumber, condition, notes];
}