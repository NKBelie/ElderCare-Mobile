import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

class CheckInSchedule {
  static const collectionPath = 'check_in_schedules';
  final String id;
  final String elderId;
  final int startMinuteOfDay;
  final int endMinuteOfDay;
  final String timeZone;
  final bool enabled;
  final DateTime updatedAt;
  const CheckInSchedule({
    required this.id,
    required this.elderId,
    required this.startMinuteOfDay,
    required this.endMinuteOfDay,
    this.timeZone = 'Africa/Kigali',
    this.enabled = true,
    required this.updatedAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    if (startMinuteOfDay < 0 ||
        startMinuteOfDay > 1439 ||
        endMinuteOfDay <= startMinuteOfDay ||
        endMinuteOfDay > 1440) {
      throw ArgumentError('Invalid same-day check-in window');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'startMinuteOfDay': startMinuteOfDay,
      'endMinuteOfDay': endMinuteOfDay,
      'timeZone': timeZone,
      'enabled': enabled,
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory CheckInSchedule.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = CheckInSchedule(
      id: doc.id,
      elderId: data['elderId'] as String,
      startMinuteOfDay: data['startMinuteOfDay'] as int,
      endMinuteOfDay: data['endMinuteOfDay'] as int,
      timeZone: data['timeZone'] as String? ?? 'Africa/Kigali',
      enabled: data['enabled'] as bool? ?? true,
      updatedAt: readDate(data['updatedAt'], 'updatedAt'),
    );
    model.validate();
    return model;
  }
}
