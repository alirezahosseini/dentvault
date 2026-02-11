import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment_model.dart';
import '../../core/enums/appointment_status.dart';
import '../../config/constants/firestore_collections.dart';

class AppointmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _collection =>
      _firestore.collection(FirestoreCollections.appointments);

  Future<List<AppointmentModel>> getAllAppointments() async {
    final snapshot = await _collection
        .orderBy('dateTime', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => AppointmentModel.fromFirestore(doc))
        .toList();
  }

  Future<List<AppointmentModel>> getPatientAppointments(String patientId) async {
    final snapshot = await _collection
        .where('patientId', isEqualTo: patientId)
        .orderBy('dateTime', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => AppointmentModel.fromFirestore(doc))
        .toList();
  }

  Future<List<AppointmentModel>> getUpcomingAppointments() async {
    final snapshot = await _collection
        .where('dateTime', isGreaterThanOrEqualTo: Timestamp.now())
        .where('status', whereIn: [
      AppointmentStatus.scheduled.name,
      AppointmentStatus.confirmed.name,
    ])
        .orderBy('dateTime')
        .limit(10)
        .get();
    return snapshot.docs
        .map((doc) => AppointmentModel.fromFirestore(doc))
        .toList();
  }

  Future<List<AppointmentModel>> getAppointmentsByDate(DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    final snapshot = await _collection
        .where('dateTime', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('dateTime', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .orderBy('dateTime')
        .get();
    return snapshot.docs
        .map((doc) => AppointmentModel.fromFirestore(doc))
        .toList();
  }

  Future<String> addAppointment(AppointmentModel appointment) async {
    final doc = await _collection.add(appointment.toFirestore());
    return doc.id;
  }

  Future<void> updateAppointment(AppointmentModel appointment) async {
    await _collection.doc(appointment.id).update(appointment.toFirestore());
  }

  Future<void> updateAppointmentStatus(
      String id,
      AppointmentStatus status,
      ) async {
    await _collection.doc(id).update({
      'status': status.name,
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> deleteAppointment(String id) async {
    await _collection.doc(id).delete();
  }

  Stream<List<AppointmentModel>> appointmentsStream() {
    return _collection
        .orderBy('dateTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => AppointmentModel.fromFirestore(doc))
        .toList());
  }

  Future<int> getTodayAppointmentsCount() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    final snapshot = await _collection
        .where('dateTime', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('dateTime', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();
    return snapshot.count ?? 0;
  }
}