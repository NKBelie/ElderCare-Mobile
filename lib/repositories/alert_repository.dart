import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/alert.dart';

import 'firestore_repository.dart';

class CareAlertRepository extends FirestoreRepository<CareAlert> {
  CareAlertRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: CareAlert.collectionPath,
        decode: CareAlert.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<CareAlert>> watchByElderId(String userId) =>
      watchBy('elderId', userId);
}
