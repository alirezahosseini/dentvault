import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/invoice_model.dart';
import '../../config/constants/firestore_collections.dart';

class InvoiceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _collection =>
      _firestore.collection(FirestoreCollections.invoices);

  Future<List<InvoiceModel>> getAllInvoices() async {
    final snapshot = await _collection
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => InvoiceModel.fromFirestore(doc)).toList();
  }

  Future<List<InvoiceModel>> getPatientInvoices(String patientId) async {
    final snapshot = await _collection
        .where('patientId', isEqualTo: patientId)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => InvoiceModel.fromFirestore(doc)).toList();
  }

  Future<String> addInvoice(InvoiceModel invoice) async {
    final doc = await _collection.add(invoice.toFirestore());
    return doc.id;
  }

  Future<void> updateInvoice(InvoiceModel invoice) async {
    await _collection.doc(invoice.id).update(invoice.toFirestore());
  }

  Future<void> markAsPaid(String id, String paymentMethod) async {
    await _collection.doc(id).update({
      'isPaid': true,
      'paymentMethod': paymentMethod,
      'paidAt': Timestamp.now(),
    });
  }

  Future<void> deleteInvoice(String id) async {
    await _collection.doc(id).delete();
  }

  Future<String> generateInvoiceNumber() async {
    final snapshot = await _collection.count().get();
    final count = (snapshot.count ?? 0) + 1;
    return 'DV-${DateTime.now().year}-${count.toString().padLeft(5, '0')}';
  }
}