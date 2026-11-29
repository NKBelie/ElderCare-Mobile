import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:elder_care/models/notification_preference.dart';

import 'firestore_repository.dart';

class NotificationPreferenceRepository
    extends FirestoreRepository<NotificationPreference> {
  NotificationPreferenceRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: NotificationPreference.collectionPath,
        decode: NotificationPreference.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.userId,
      );
}
