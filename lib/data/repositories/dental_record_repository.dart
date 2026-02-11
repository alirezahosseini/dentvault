import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/dental_record_model.dart';
import '../models/treatment_model.dart';
import '../../config/constants/firestore_collections.dart';

class DentalRecordRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _recordsCollection =>
      _firestore.collection(FirestoreCollections.dentalRecords);

  CollectionReference get _treatmentsCollection =>
      _firestore.collection(FirestoreCollections.treatments);

  // Dental Records
  Future<DentalRecordModel?> getDentalRecord(String patientId) async {
    final snapshot = await _recordsCollection
        .where('patientId', isEqualTo: patientId)
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) return null;
    return DentalRecordModel.fromFirestore(snapshot.docs.first);
  }

  Future<void> updateDentalRecord(DentalRecordModel record) async {
    final snapshot = await _recordsCollection
        .where('patientId', isEqualTo: record.patientId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      await _recordsCollection.add(record.toFirestore());
    } else {
      await _recordsCollection
          .doc(snapshot.docs.first.id)
          .update(record.toFirestore());
    }
  }

  Future<void> updateToothRecord(
      String patientId,
      int toothNumber,
      ToothRecord toothRecord,
      String updatedBy,
      ) async {
    final snapshot = await _recordsCollection
        .where('patientId', isEqualTo: patientId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      await _recordsCollection.add({
        'patientId': patientId,
        'teethRecords': {
          toothNumber.toString(): toothRecord.toMap(),
        },
        'lastUpdated': Timestamp.now(),
        'updatedBy': updatedBy,
      });
    } else {
      await _recordsCollection.doc(snapshot.docs.first.id).update({
        'teethRecords.${toothNumber.toString()}': toothRecord.toMap(),
        'lastUpdated': Timestamp.now(),
        'updatedBy': updatedBy,
      });
    }
  }

  // Treatments
  Future<List<TreatmentModel>> getPatientTreatments(String patientId) async {
    final snapshot = await _treatmentsCollection
        .where('patientId', isEqualTo: patientId)
        .orderBy('treatmentDate', descending: true)
        .get();
    return snapshot.docs.map((doc) => TreatmentModel.fromFirestore(doc)).toList();
  }

  Future<List<TreatmentModel>> getAllTreatments() async {
    final snapshot = await _treatmentsCollection
        .orderBy('treatmentDate', descending: true)
        .limit(50)
        .get();
    return snapshot.docs.map((doc) => TreatmentModel.fromFirestore(doc)).toList();
  }

  Future<String> addTreatment(TreatmentModel treatment) async {
    final doc = await _treatmentsCollection.add(treatment.toFirestore());
    return doc.id;
  }

  Future<void> updateTreatment(TreatmentModel treatment) async {
    await _treatmentsCollection.doc(treatment.id).update(treatment.toFirestore());
  }

  Future<void> deleteTreatment(String id) async {
    await _treatmentsCollection.doc(id).delete();
  }

  Stream<List<TreatmentModel>> patientTreatmentsStream(String patientId) {
    return _treatmentsCollection
        .where('patientId', isEqualTo: patientId)
        .orderBy('treatmentDate', descending: true)
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((doc) => TreatmentModel.fromFirestore(doc)).toList());
  }

  Future<int> getTreatmentsCount() async {
    final snapshot = await _treatmentsCollection.count().get();
    return snapshot.count ?? 0;
  }

  Future<double> getTotalRevenue() async {
    final snapshot = await _treatmentsCollection.get();
    double total = 0;
    for (var doc in snapshot.docs) {
      total += ((doc.data() as Map<String, dynamic>)['cost'] ?? 0).toDouble();
    }
    return total;
  }
}