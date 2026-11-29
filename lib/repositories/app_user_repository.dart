import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';
import 'firestore_repository.dart';

class AppUserRepository extends FirestoreRepository<AppUser> {
  AppUserRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: AppUser.collectionPath,
        decode: AppUser.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );
}
