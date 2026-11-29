import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum AlertType { missedCheckIn, helpRequested }

enum AlertStatus { open, acknowledged, resolved, falseAlarm }

class CareAlert {
  static const collectionPath = 'alerts';
  final String id;
  final String elderId;
  final String scheduleId;
  final String localDate;
  final AlertType type;
  final AlertStatus status;
  final int currentEscalationStep;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final String? resolvedByUserId;
  const CareAlert({
    required this.id,
    required this.elderId,
    required this.scheduleId,
    required this.localDate,
    required this.type,
    this.status = AlertStatus.open,
    this.currentEscalationStep = 0,
    required this.createdAt,
    this.resolvedAt,
    this.resolvedByUserId,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(scheduleId, 'scheduleId');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'scheduleId': scheduleId,
      'localDate': localDate,
      'type': type.name,
      'status': status.name,
      'currentEscalationStep': currentEscalationStep,
      'createdAt': Timestamp.fromDate(createdAt),
      'resolvedAt': resolvedAt == null ? null : Timestamp.fromDate(resolvedAt!),
      'resolvedByUserId': resolvedByUserId,
    };
  }

  factory CareAlert.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = CareAlert(
      id: doc.id,
      elderId: data['elderId'] as String,
      scheduleId: data['scheduleId'] as String,
      localDate: data['localDate'] as String,
      type: readEnum(AlertType.values, data['type'], 'type'),
      status: data['status'] == null
          ? AlertStatus.open
          : readEnum(AlertStatus.values, data['status'], 'status'),
      currentEscalationStep: data['currentEscalationStep'] as int? ?? 0,
      createdAt: readDate(data['createdAt'], 'createdAt'),
      resolvedAt: readNullableDate(data['resolvedAt'], 'resolvedAt'),
      resolvedByUserId: data['resolvedByUserId'] as String?,
    );
    model.validate();
    return model;
  }
}
