import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/caregiver_assignment.dart';

import 'firestore_repository.dart';

class CaregiverAssignmentRepository
    extends FirestoreRepository<CaregiverAssignment> {
  CaregiverAssignmentRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: CaregiverAssignment.collectionPath,
        decode: CaregiverAssignment.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<CaregiverAssignment>> watchByElderId(String userId) =>
      watchBy('elderId', userId);

  Stream<List<CaregiverAssignment>> watchByCaregiverId(String userId) =>
      watchBy('caregiverId', userId);
}
