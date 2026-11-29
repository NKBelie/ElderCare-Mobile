import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

class NotificationPreference {
  static const collectionPath = 'notification_preferences';
  final String userId;
  final bool pushEnabled;
  final bool smsEnabled;
  final bool emailEnabled;
  final bool quietHoursEnabled;
  final DateTime updatedAt;
  const NotificationPreference({
    required this.userId,
    this.pushEnabled = true,
    this.smsEnabled = false,
    this.emailEnabled = false,
    this.quietHoursEnabled = false,
    required this.updatedAt,
  });

  void validate() {
    requiredText(userId, 'userId');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'userId': userId,
      'pushEnabled': pushEnabled,
      'smsEnabled': smsEnabled,
      'emailEnabled': emailEnabled,
      'quietHoursEnabled': quietHoursEnabled,
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory NotificationPreference.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['userId'] != null && data['userId'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = NotificationPreference(
      userId: doc.id,
      pushEnabled: data['pushEnabled'] as bool? ?? true,
      smsEnabled: data['smsEnabled'] as bool? ?? false,
      emailEnabled: data['emailEnabled'] as bool? ?? false,
      quietHoursEnabled: data['quietHoursEnabled'] as bool? ?? false,
      updatedAt: readDate(data['updatedAt'], 'updatedAt'),
    );
    model.validate();
    return model;
  }
}
