import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/accessibility_settings.dart';

import 'firestore_repository.dart';

class AccessibilitySettingsRepository
    extends FirestoreRepository<AccessibilitySettings> {
  AccessibilitySettingsRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: AccessibilitySettings.collectionPath,
        decode: AccessibilitySettings.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.userId,
      );
}
