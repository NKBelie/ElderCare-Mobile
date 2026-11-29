import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firestore_codec.dart';

enum AccessibilityMode { guided, adaptive, standard }

class AccessibilitySettings {
  static const collectionPath = 'accessibility_settings';
  final String userId;
  final AccessibilityMode mode;
  final double fontScale;
  final bool highContrast;
  final bool voicePrompts;
  final bool reducedMotion;
  final String languageCode;
  final DateTime updatedAt;
  const AccessibilitySettings({
    required this.userId,
    this.mode = AccessibilityMode.guided,
    this.fontScale = 1.25,
    this.highContrast = true,
    this.voicePrompts = false,
    this.reducedMotion = true,
    this.languageCode = 'en',
    required this.updatedAt,
  });

  void validate() {
    requiredText(userId, 'userId');
    if (fontScale < 1.0 || fontScale > 2.0) {
      throw ArgumentError('fontScale must be 1.0–2.0');
    }
  }

  Map<String, dynamic> toFirestore() {
    validate();
    return {
      'userId': userId,
      'mode': mode.name,
      'fontScale': fontScale,
      'highContrast': highContrast,
      'voicePrompts': voicePrompts,
      'reducedMotion': reducedMotion,
      'languageCode': languageCode,
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory AccessibilitySettings.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing document: ${doc.reference.path}');
    }
    if (data['userId'] != null && data['userId'] != doc.id) {
      throw FormatException('Document ID mismatch');
    }
    final model = AccessibilitySettings(
      userId: doc.id,
      mode: data['mode'] == null
          ? AccessibilityMode.guided
          : readEnum(AccessibilityMode.values, data['mode'], 'mode'),
      fontScale: (data['fontScale'] as num?)?.toDouble() ?? 1.25,
      highContrast: data['highContrast'] as bool? ?? true,
      voicePrompts: data['voicePrompts'] as bool? ?? false,
      reducedMotion: data['reducedMotion'] as bool? ?? true,
      languageCode: data['languageCode'] as String? ?? 'en',
      updatedAt: readDate(data['updatedAt'], 'updatedAt'),
    );
    model.validate();
    return model;
  }
}
