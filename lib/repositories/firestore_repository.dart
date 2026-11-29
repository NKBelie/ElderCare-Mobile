import 'package:cloud_firestore/cloud_firestore.dart';

/// Typed document repository. Firestore Security Rules authorize EVERY request.
/// Calls for restricted operations fail with permission-denied until supported
/// by a trusted server-side workflow and matching rules.
class FirestoreRepository<T> {
  final FirebaseFirestore db;
  final String collectionPath;
  final T Function(DocumentSnapshot<Map<String, dynamic>>) decode;
  final Map<String, dynamic> Function(T) encode;
  final String Function(T) documentId;

  FirestoreRepository({
    required this.db,
    required this.collectionPath,
    required this.decode,
    required this.encode,
    required this.documentId,
  });

  CollectionReference<Map<String, dynamic>> get collection =>
      db.collection(collectionPath);

  Future<T?> get(String id) async {
    final doc = await collection.doc(id).get();
    return doc.exists ? decode(doc) : null;
  }

  Stream<T?> watch(String id) => collection
      .doc(id)
      .snapshots()
      .map((doc) => doc.exists ? decode(doc) : null);

  Future<void> create(T item) =>
      collection.doc(documentId(item)).set(encode(item));

  /// Updates existing document only; no upsert.
  Future<void> update(T item) =>
      collection.doc(documentId(item)).update(encode(item));

  /// Use only if a specific Firestore rule permits deletion.
  Future<void> delete(String id) => collection.doc(id).delete();

  Stream<List<T>> watchBy(String field, String value, {int limit = 50}) {
    if (limit < 1 || limit > 100) throw ArgumentError('limit must be 1..100');
    return collection
        .where(field, isEqualTo: value)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(decode).toList());
  }
}
