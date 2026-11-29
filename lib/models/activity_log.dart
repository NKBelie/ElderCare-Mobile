import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

class ActivityLog {
  static const collectionPath = 'activity_logs';
  final String id;
  final String actorUserId;
  final String? elderId;
  final String action;
  final DateTime createdAt;
  final String? details;
  const ActivityLog({
    required this.id,
    required this.actorUserId,
    this.elderId,
    required this.action,
    required this.createdAt,
    this.details,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(actorUserId, 'actorUserId');
    requiredText(action, 'action');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'actorUserId': actorUserId,
      'elderId': elderId,
      'action': action,
      'createdAt': Timestamp.fromDate(createdAt),
      'details': details,
    };
  }

  factory ActivityLog.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = ActivityLog(
      id: doc.id,
      actorUserId: data['actorUserId'] as String,
      elderId: data['elderId'] as String?,
      action: data['action'] as String,
      createdAt: readDate(data['createdAt'], 'createdAt'),
      details: data['details'] as String?,
    );
    model.validate();
    return model;
  }
}
