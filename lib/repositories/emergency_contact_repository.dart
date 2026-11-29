import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/emergency_contact.dart';

import 'firestore_repository.dart';

class EmergencyContactRepository extends FirestoreRepository<EmergencyContact> {
  EmergencyContactRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: EmergencyContact.collectionPath,
        decode: EmergencyContact.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<EmergencyContact>> watchByElderId(String userId) =>
      watchBy('elderId', userId);
}
