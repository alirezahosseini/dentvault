import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/patient_model.dart';
import '../../config/constants/firestore_collections.dart';

class PatientRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _collection =>
      _firestore.collection(FirestoreCollections.patients);

  Future<List<PatientModel>> getAllPatients() async {
    final snapshot = await _collection
        .where('isActive', isEqualTo: true)
        .orderBy('fullName')
        .get();
    return snapshot.docs.map((doc) => PatientModel.fromFirestore(doc)).toList();
  }

  Future<PatientModel?> getPatient(String id) async {
    final doc = await _collection.doc(id).get();
    if (!doc.exists) return null;
    return PatientModel.fromFirestore(doc);
  }

  Future<PatientModel?> getPatientByUserId(String userId) async {
    final snapshot = await _collection
        .where('userId', isEqualTo: userId)
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) return null;
    return PatientModel.fromFirestore(snapshot.docs.first);
  }

  Future<String> addPatient(PatientModel patient) async {
    final doc = await _collection.add(patient.toFirestore());
    return doc.id;
  }

  Future<void> updatePatient(PatientModel patient) async {
    await _collection.doc(patient.id).update(patient.toFirestore());
  }

  Future<void> deletePatient(String id) async {
    await _collection.doc(id).update({'isActive': false});
  }

  Future<void> permanentlyDeletePatient(String id) async {
    await _collection.doc(id).delete();
  }

  Future<List<PatientModel>> searchPatients(String query) async {
    final snapshot = await _collection
        .where('isActive', isEqualTo: true)
        .orderBy('fullName')
        .startAt([query])
        .endAt(['$query\uf8ff'])
        .get();
    return snapshot.docs.map((doc) => PatientModel.fromFirestore(doc)).toList();
  }

  Stream<List<PatientModel>> patientsStream() {
    return _collection
        .where('isActive', isEqualTo: true)
        .orderBy('fullName')
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((doc) => PatientModel.fromFirestore(doc)).toList());
  }

  Future<int> getPatientsCount() async {
    final snapshot = await _collection
        .where('isActive', isEqualTo: true)
        .count()
        .get();
    return snapshot.count ?? 0;
  }
}