import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

class EmergencyContact {
  static const collectionPath = 'emergency_contacts';
  final String id;
  final String elderId;
  final String fullName;
  final String phoneNumber;
  final String relationship;
  final int priority;
  final DateTime createdAt;
  const EmergencyContact({
    required this.id,
    required this.elderId,
    required this.fullName,
    required this.phoneNumber,
    required this.relationship,
    this.priority = 1,
    required this.createdAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(elderId, 'elderId');
    requiredText(fullName, 'fullName');
    requiredText(phoneNumber, 'phoneNumber');
    requiredText(relationship, 'relationship');
    if (priority < 1) throw ArgumentError('priority must be positive');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'elderId': elderId,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'relationship': relationship,
      'priority': priority,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory EmergencyContact.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = EmergencyContact(
      id: doc.id,
      elderId: data['elderId'] as String,
      fullName: data['fullName'] as String,
      phoneNumber: data['phoneNumber'] as String,
      relationship: data['relationship'] as String,
      priority: data['priority'] as int? ?? 1,
      createdAt: readDate(data['createdAt'], 'createdAt'),
    );
    model.validate();
    return model;
  }
}
