import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/family_connection.dart';
import 'firestore_repository.dart';

class FamilyConnectionRepository extends FirestoreRepository<FamilyConnection> {
  FamilyConnectionRepository({FirebaseFirestore? firestore})
    : super(
        db: firestore ?? FirebaseFirestore.instance,
        collectionPath: FamilyConnection.collectionPath,
        decode: FamilyConnection.fromFirestore,
        encode: (item) => item.toFirestore(),
        documentId: (item) => item.id,
      );

  Stream<List<FamilyConnection>> watchByElderId(String userId) =>
      watchBy('elderId', userId);

  Stream<List<FamilyConnection>> watchByFamilyMemberId(String userId) =>
      watchBy('familyMemberId', userId);

  String get _currentUid {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      throw StateError('Please sign in first.');
    }

    return uid;
  }

  // The same ID format is used by Firestore Security Rules.
  String connectionId(String elderId, String familyId) {
    return '${elderId}_$familyId';
  }

  // Create a pending invitation as the signed-in elder.
  Future<void> inviteFamilyMember({
    required String familyMemberId,
    required FamilyRelationship relationship,
    required bool canViewCheckIns,
    required bool receiveAlerts,
    required int escalationOrder,
  }) async {
    final elderId = _currentUid;
    final familyId = familyMemberId.trim();

    if (familyId.isEmpty || elderId == familyId) {
      throw ArgumentError('Enter a valid family member UID.');
    }

    final invitation = FamilyConnection(
      id: connectionId(elderId, familyId),
      elderId: elderId,
      familyMemberId: familyId,
      relationship: relationship,
      status: ConnectionStatus.pending,
      canViewCheckIns: canViewCheckIns,
      receiveAlerts: receiveAlerts,
      escalationOrder: escalationOrder,
      createdAt: DateTime.now().toUtc(),
    );

    invitation.validate();

    // create() is inherited from FirestoreRepository.
    // Check existence to provide a clear error.
    final existing = await get(invitation.id);

    if (existing != null) {
      throw StateError('A connection already exists for this person.');
    }

    await create(invitation);
  }

  // Only the invited family member can accept.
  Future<void> acceptInvitation(FamilyConnection invitation) async {
    if (invitation.familyMemberId != _currentUid) {
      throw StateError('This invitation is not for you.');
    }

    if (invitation.status != ConnectionStatus.pending) {
      throw StateError('Invitation is no longer pending.');
    }

    await collection.doc(invitation.id).update({
      'status': ConnectionStatus.active.name,
    });
  }

  // Either participant can revoke the relationship.
  Future<void> revokeConnection(FamilyConnection connection) async {
    final uid = _currentUid;

    if (uid != connection.elderId && uid != connection.familyMemberId) {
      throw StateError('Permission denied.');
    }

    await collection.doc(connection.id).update({
      'status': ConnectionStatus.revoked.name,
    });
  }

  // Explicitly decline a pending invitation.
  Future<void> declineInvitation(FamilyConnection invitation) async {
    if (invitation.familyMemberId != _currentUid ||
        invitation.status != ConnectionStatus.pending) {
      throw StateError('Cannot decline this invitation.');
    }

    await collection.doc(invitation.id).update({
      'status': ConnectionStatus.revoked.name,
    });
  }
}
