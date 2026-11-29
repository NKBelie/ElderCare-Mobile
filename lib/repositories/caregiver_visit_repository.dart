import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/caregiver_visit.dart';

import 'firestore_repository.dart';

class CaregiverVisitRepository extends FirestoreRepository<CaregiverVisit> {
  CaregiverVisitRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: CaregiverVisit.collectionPath,
        decode: CaregiverVisit.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<CaregiverVisit>> watchByElderId(String userId) =>
      watchBy('elderId', userId);

  Stream<List<CaregiverVisit>> watchByCaregiverId(String userId) =>
      watchBy('caregiverId', userId);
}
