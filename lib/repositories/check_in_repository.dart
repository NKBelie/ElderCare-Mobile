import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/check_in.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/check_in_schedule.dart';

import 'firestore_repository.dart';

class CheckInRepository extends FirestoreRepository<CheckIn> {
  CheckInRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: CheckIn.collectionPath,
        decode: CheckIn.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<CheckIn>> watchByElderId(String userId) =>
      watchBy('elderId', userId);

  Future<bool> recordSelfCheckIn(String elderId) async {
    final authUser = FirebaseAuth.instance.currentUser;

    if (authUser == null || authUser.uid != elderId) {
      throw StateError('You must sign in as this elder.');
    }

    // Kigali uses UTC+2 throughout the year.
    // This is a client-side date calculation for the MVP.
    final now = DateTime.now().toUtc();
    final kigaliNow = now.add(const Duration(hours: 2));

    final localDate =
        '${kigaliNow.year.toString().padLeft(4, '0')}-'
        '${kigaliNow.month.toString().padLeft(2, '0')}-'
        '${kigaliNow.day.toString().padLeft(2, '0')}';

    final minuteOfDay = kigaliNow.hour * 60 + kigaliNow.minute;

    final documentId = '${elderId}_$localDate';

    final scheduleRef = db.collection('check_in_schedules').doc(elderId);

    final checkInRef = collection.doc(documentId);

    return db.runTransaction<bool>((transaction) async {
      final scheduleSnapshot = await transaction.get(scheduleRef);

      final existingCheckIn = await transaction.get(checkInRef);

      if (existingCheckIn.exists) {
        return false; // Already checked in today.
      }

      if (!scheduleSnapshot.exists) {
        throw StateError('Check-in schedule not found.');
      }

      final schedule = CheckInSchedule.fromFirestore(scheduleSnapshot);

      if (!schedule.enabled || schedule.timeZone != 'Africa/Kigali') {
        throw StateError('Check-in schedule is unavailable.');
      }

      if (minuteOfDay < schedule.startMinuteOfDay ||
          minuteOfDay >= schedule.endMinuteOfDay) {
        throw StateError('The check-in window is not currently open.');
      }

      transaction.set(checkInRef, {
        'id': documentId,
        'elderId': elderId,
        'scheduleId': schedule.id,
        'localDate': localDate,
        'checkedInAt': FieldValue.serverTimestamp(),
        'method': CheckInMethod.self.name,
        'recordedByUserId': elderId,
      });

      return true;
    });
  }

  Stream<List<Map<String, dynamic>>> watchElderHistory(String elderId) {
    return FirebaseFirestore.instance
        .collection('check_ins')
        .where('elderId', isEqualTo: elderId)
        .orderBy('localDate', descending: true)
        .limit(30)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return {
              ...doc.data(),
              'id': doc.id,
              'isPending': doc.metadata.hasPendingWrites,
              'fromCache': snapshot.metadata.isFromCache,
            };
          }).toList();
        });
  }
}
