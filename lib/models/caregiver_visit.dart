import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum VisitOutcome { completed, elderUnavailable, followUpRequired }

class CaregiverVisit {
  static const collectionPath = 'caregiver_visits';
  final String id;
  final String elderId;
  final String caregiverId;
  final DateTime visitedAt;
  final String? notes;
  final VisitOutcome outcome;
  final DateTime createdAt;
  const CaregiverVisit({
    required this.id,
    required this.elderId,
    required this.caregiverId,
    required this.visitedAt,
    this.notes,
    this.outcome = VisitOutcome.completed,
    required this.createdAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(caregiverId, 'caregiverId');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'caregiverId': caregiverId,
      'visitedAt': Timestamp.fromDate(visitedAt),
      'notes': notes,
      'outcome': outcome.name,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory CaregiverVisit.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = CaregiverVisit(
      id: doc.id,
      elderId: data['elderId'] as String,
      caregiverId: data['caregiverId'] as String,
      visitedAt: readDate(data['visitedAt'], 'visitedAt'),
      notes: data['notes'] as String?,
      outcome: data['outcome'] == null
          ? VisitOutcome.completed
          : readEnum(VisitOutcome.values, data['outcome'], 'outcome'),
      createdAt: readDate(data['createdAt'], 'createdAt'),
    );
    model.validate();
    return model;
  }
}
