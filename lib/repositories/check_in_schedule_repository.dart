import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/check_in_schedule.dart';

import 'firestore_repository.dart';

class CheckInScheduleRepository extends FirestoreRepository<CheckInSchedule> {
  CheckInScheduleRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: CheckInSchedule.collectionPath,
        decode: CheckInSchedule.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<CheckInSchedule>> watchByElderId(String userId) =>
      watchBy('elderId', userId);
}
