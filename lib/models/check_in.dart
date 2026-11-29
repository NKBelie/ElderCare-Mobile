import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum CheckInMethod { self, assisted }

class CheckIn {
  static const collectionPath = 'check_ins';
  final String id;
  final String elderId;
  final String scheduleId;
  final String localDate;
  final DateTime checkedInAt;
  final CheckInMethod method;
  final String recordedByUserId;
  const CheckIn({
    required this.id,
    required this.elderId,
    required this.scheduleId,
    required this.localDate,
    required this.checkedInAt,
    this.method = CheckInMethod.self,
    required this.recordedByUserId,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(scheduleId, 'scheduleId');
    requiredText(recordedByUserId, 'recordedByUserId');
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(localDate)) {
      throw ArgumentError('localDate must be YYYY-MM-DD');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'scheduleId': scheduleId,
      'localDate': localDate,
      'checkedInAt': Timestamp.fromDate(checkedInAt),
      'method': method.name,
      'recordedByUserId': recordedByUserId,
    };
  }

  factory CheckIn.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = CheckIn(
      id: doc.id,
      elderId: data['elderId'] as String,
      scheduleId: data['scheduleId'] as String,
      localDate: data['localDate'] as String,
      checkedInAt: readDate(data['checkedInAt'], 'checkedInAt'),
      method: data['method'] == null
          ? CheckInMethod.self
          : readEnum(CheckInMethod.values, data['method'], 'method'),
      recordedByUserId: data['recordedByUserId'] as String,
    );
    model.validate();
    return model;
  }
}
