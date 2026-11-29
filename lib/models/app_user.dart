import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum UserRole { elder, familyMember, caregiver, admin }

enum AccountStatus { active, inactive, suspended }

class AppUser {
  static const collectionPath = 'users';
  final String id;
  final String fullName;
  final String phoneNumber;
  final String? email;
  final UserRole role;
  final AccountStatus status;
  final String? profileImageUrl;
  final DateTime createdAt;
  const AppUser({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.email,
    required this.role,
    this.status = AccountStatus.active,
    this.profileImageUrl,
    required this.createdAt,
  });

  void validate() {
    requiredText(id, 'id');
    requiredText(fullName, 'fullName');
    requiredText(phoneNumber, 'phoneNumber');
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'id': id,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'email': email,
      'role': role.name,
      'status': status.name,
      'profileImageUrl': profileImageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory AppUser.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['id'] != null && data['id'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = AppUser(
      id: doc.id,
      fullName: data['fullName'] as String,
      phoneNumber: data['phoneNumber'] as String,
      email: data['email'] as String?,
      role: readEnum(UserRole.values, data['role'], 'role'),
      status: data['status'] == null
          ? AccountStatus.active
          : readEnum(AccountStatus.values, data['status'], 'status'),
      profileImageUrl: data['profileImageUrl'] as String?,
      createdAt: readDate(data['createdAt'], 'createdAt'),
    );
    model.validate();
    return model;
  }
}
