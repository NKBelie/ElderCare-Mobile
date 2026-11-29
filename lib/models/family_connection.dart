import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum FamilyRelationship {
  daughter,
  son,
  spouse,
  sibling,
  grandchild,
  relative,
  other,
}

enum ConnectionStatus { pending, active, revoked }

class FamilyConnection {
  static const collectionPath = 'family_connections';
  final String id;
  final String elderId;
  final String familyMemberId;
  final FamilyRelationship relationship;
  final ConnectionStatus status;
  final bool canViewCheckIns;
  final bool receiveAlerts;
  final int escalationOrder;
  final DateTime createdAt;
  const FamilyConnection({
    required this.id,
    required this.elderId,
    required this.familyMemberId,
    required this.relationship,
    this.status = ConnectionStatus.pending,
    this.canViewCheckIns = true,
    this.receiveAlerts = true,
    required this.escalationOrder,
    required this.createdAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(familyMemberId, 'familyMemberId');
    if (elderId == familyMemberId || escalationOrder < 1) {
      throw ArgumentError('Invalid family relationship');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'familyMemberId': familyMemberId,
      'relationship': relationship.name,
      'status': status.name,
      'canViewCheckIns': canViewCheckIns,
      'receiveAlerts': receiveAlerts,
      'escalationOrder': escalationOrder,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory FamilyConnection.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = FamilyConnection(
      id: doc.id,
      elderId: data['elderId'] as String,
      familyMemberId: data['familyMemberId'] as String,
      relationship: readEnum(
        FamilyRelationship.values,
        data['relationship'],
        'relationship',
      ),
      status: data['status'] == null
          ? ConnectionStatus.pending
          : readEnum(ConnectionStatus.values, data['status'], 'status'),
      canViewCheckIns: data['canViewCheckIns'] as bool? ?? true,
      receiveAlerts: data['receiveAlerts'] as bool? ?? true,
      escalationOrder: data['escalationOrder'] as int,
      createdAt: readDate(data['createdAt'], 'createdAt'),
    );
    model.validate();
    return model;
  }
}
