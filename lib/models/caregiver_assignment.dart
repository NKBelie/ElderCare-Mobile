import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum AssignmentStatus { pending, active, paused, revoked }

class CaregiverAssignment {
  static const collectionPath = 'caregiver_assignments';
  final String id;
  final String elderId;
  final String caregiverId;
  final String assignedByUserId;
  final AssignmentStatus status;
  final DateTime createdAt;
  const CaregiverAssignment({
    required this.id,
    required this.elderId,
    required this.caregiverId,
    required this.assignedByUserId,
    this.status = AssignmentStatus.pending,
    required this.createdAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(caregiverId, 'caregiverId');
    requiredText(assignedByUserId, 'assignedByUserId');
    if (elderId == caregiverId) {
      throw ArgumentError('Invalid caregiver assignment');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'caregiverId': caregiverId,
      'assignedByUserId': assignedByUserId,
      'status': status.name,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory CaregiverAssignment.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = CaregiverAssignment(
      id: doc.id,
      elderId: data['elderId'] as String,
      caregiverId: data['caregiverId'] as String,
      assignedByUserId: data['assignedByUserId'] as String,
      status: data['status'] == null
          ? AssignmentStatus.pending
          : readEnum(AssignmentStatus.values, data['status'], 'status'),
      createdAt: readDate(data['createdAt'], 'createdAt'),
    );
    model.validate();
    return model;
  }
}
