import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elder_care/models/elder_profile.dart';

import 'firestore_repository.dart';

class ElderProfileRepository extends FirestoreRepository<ElderProfile> {
  ElderProfileRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: ElderProfile.collectionPath,
        decode: ElderProfile.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.userId,
      );
}
