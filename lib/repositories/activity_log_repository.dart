import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/activity_log.dart';

import 'firestore_repository.dart';

class ActivityLogRepository extends FirestoreRepository<ActivityLog> {
  ActivityLogRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: ActivityLog.collectionPath,
        decode: ActivityLog.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<ActivityLog>> watchByActorUserId(String userId) =>
      watchBy('actorUserId', userId);

  Stream<List<ActivityLog>> watchByElderId(String userId) =>
      watchBy('elderId', userId);
}
