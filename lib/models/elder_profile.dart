import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum ElderGender { female, male, other, preferNotToSay }

enum LivingArrangement { alone, withFamily, withCaregiver, other }

enum OnboardingType { independent, assisted }

class ElderProfile {
  static const collectionPath = 'elder_profiles';
  final String userId;
  final DateTime? dateOfBirth;
  final ElderGender? gender;
  final String district;
  final String sector;
  final String? cell;
  final String? village;
  final LivingArrangement livingArrangement;
  final OnboardingType onboardingType;
  final String? onboardedByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ElderProfile({
    required this.userId,
    this.dateOfBirth,
    this.gender,
    required this.district,
    required this.sector,
    this.cell,
    this.village,
    required this.livingArrangement,
    required this.onboardingType,
    this.onboardedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  void validate() {
    requiredText(userId, 'userId');
    requiredText(district, 'district');
    requiredText(sector, 'sector');
    if (dateOfBirth != null && dateOfBirth!.isAfter(DateTime.now())) {
      throw ArgumentError('Future date of birth');
    }
    if (onboardingType == OnboardingType.assisted &&
        optionalText(onboardedByUserId) == null) {
      throw ArgumentError('Assisted onboarding requires helper UID');
    }
    if (onboardingType == OnboardingType.independent &&
        onboardedByUserId != null) {
      throw ArgumentError('Independent onboarding cannot have helper UID');
    }
    if (onboardedByUserId == userId) {
      throw ArgumentError('Helper must be another user');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'userId': userId,
      'dateOfBirth': dateOfBirth == null
          ? null
          : Timestamp.fromDate(dateOfBirth!),
      'gender': gender?.name,
      'district': district,
      'sector': sector,
      'cell': cell,
      'village': village,
      'livingArrangement': livingArrangement.name,
      'onboardingType': onboardingType.name,
      'onboardedByUserId': onboardedByUserId,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory ElderProfile.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['userId'] != null && data['userId'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = ElderProfile(
      userId: doc.id,
      dateOfBirth: readNullableDate(data['dateOfBirth'], 'dateOfBirth'),
      gender: readNullableEnum(ElderGender.values, data['gender'], 'gender'),
      district: data['district'] as String,
      sector: data['sector'] as String,
      cell: data['cell'] as String?,
      village: data['village'] as String?,
      livingArrangement: readEnum(
        LivingArrangement.values,
        data['livingArrangement'],
        'livingArrangement',
      ),
      onboardingType: readEnum(
        OnboardingType.values,
        data['onboardingType'],
        'onboardingType',
      ),
      onboardedByUserId: data['onboardedByUserId'] as String?,
      createdAt: readDate(data['createdAt'], 'createdAt'),
      updatedAt: readDate(data['updatedAt'], 'updatedAt'),
    );
    model.validate();
    return model;
  }
}
