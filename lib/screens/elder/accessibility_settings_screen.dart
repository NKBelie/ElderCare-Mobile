import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/accessibility_settings.dart';
import '../../repositories/accessibility_settings_repository.dart';

class ElderAccessibilitySettingsScreen extends StatefulWidget {
  const ElderAccessibilitySettingsScreen({super.key});

  @override
  State<ElderAccessibilitySettingsScreen> createState() =>
      _ElderAccessibilitySettingsScreenState();
}

class _ElderAccessibilitySettingsScreenState
    extends State<ElderAccessibilitySettingsScreen> {
  static const Color primary = Color(0xFF087F70);
  static const Color darkGreen = Color(0xFF174D42);
  static const Color background = Color(0xFFF3F8F5);

  final _repository = AccessibilitySettingsRepository();

  late final String _uid;
  late Future<AccessibilitySettings?> _settingsFuture;

  AccessibilityMode _mode = AccessibilityMode.guided;
  double _fontScale = 1.25;
  bool _highContrast = true;
  bool _voicePrompts = false;
  bool _reducedMotion = true;

  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();

    _uid = FirebaseAuth.instance.currentUser!.uid;
    _settingsFuture = _repository.get(_uid);
  }

  void _loadPreferences(AccessibilitySettings? settings) {
    if (_loaded) return;

    _mode = settings?.mode ?? AccessibilityMode.guided;
    _fontScale = settings?.fontScale ?? 1.25;
    _highContrast = settings?.highContrast ?? true;
    _voicePrompts = settings?.voicePrompts ?? false;
    _reducedMotion = settings?.reducedMotion ?? true;

    _loaded = true;
  }

  void _retryLoading() {
    setState(() {
      _loaded = false;
      _settingsFuture = _repository.get(_uid);
    });
  }

  Future<void> _save() async {
    if (_saving) return;

    setState(() {
      _saving = true;
    });

    bool saved = false;

    try {
      final existing = await _repository.get(_uid);

      final settings = AccessibilitySettings(
        userId: _uid,
        mode: _mode,
        fontScale: _fontScale,
        highContrast: _highContrast,
        voicePrompts: _voicePrompts,
        reducedMotion: _reducedMotion,
        languageCode: existing?.languageCode ?? 'en',
        updatedAt: DateTime.now().toUtc(),
      );

      settings.validate();

      if (existing == null) {
        await _repository.create(settings);
      } else {
        await _repository.update(settings);
      }

      saved = true;
    } catch (error) {
      debugPrint('Accessibility save error: $error');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to save preferences. '
              'Check your connection and try again.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }

    if (!mounted || !saved) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Accessibility preferences saved.'),
        backgroundColor: primary,
      ),
    );

    Navigator.of(context).pop();
  }

  Widget _buildModeOption({
    required AccessibilityMode mode,
    required String title,
    required String description,
  }) {
    return RadioListTile<AccessibilityMode>(
      value: mode,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(description),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Accessibility Settings',
          style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
        ),
        backgroundColor: background,
        iconTheme: const IconThemeData(color: primary),
      ),
      body: FutureBuilder<AccessibilitySettings?>(
        future: _settingsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Unable to load accessibility settings.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: _retryLoading,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          _loadPreferences(snapshot.data);

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Make ElderCare work for you',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Choose how you want to use the app. '
                  'You can change these settings anytime.',
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 24),

                // ====================================
                // ACCESSIBILITY MODE
                // ====================================
                const Text(
                  'Accessibility Mode',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: RadioGroup<AccessibilityMode>(
                      groupValue: _mode,

                      // FIXED: onChanged is never null.
                      onChanged: (AccessibilityMode? value) {
                        if (_saving || value == null) return;

                        setState(() {
                          _mode = value;
                        });
                      },

                      child: Column(
                        children: [
                          _buildModeOption(
                            mode: AccessibilityMode.guided,
                            title: 'Guided Mode',
                            description:
                                'Simple navigation with fewer choices.',
                          ),
                          const Divider(height: 1),
                          _buildModeOption(
                            mode: AccessibilityMode.adaptive,
                            title: 'Adaptive Mode',
                            description: 'Personalized display preferences.',
                          ),
                          const Divider(height: 1),
                          _buildModeOption(
                            mode: AccessibilityMode.standard,
                            title: 'Standard Mode',
                            description: 'Regular dashboard navigation.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // ====================================
                // TEXT SIZE
                // ====================================
                Text(
                  'Text Size: ${_fontScale.toStringAsFixed(2)}x',
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Slider(
                  value: _fontScale.clamp(1.0, 2.0),
                  min: 1.0,
                  max: 2.0,
                  divisions: 4,
                  label: '${_fontScale.toStringAsFixed(2)}x',
                  activeColor: primary,
                  onChanged: _saving
                      ? null
                      : (value) {
                          setState(() {
                            _fontScale = value;
                          });
                        },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [Text('Normal'), Text('Extra Large')],
                ),

                const SizedBox(height: 12),

                Text(
                  'Preview: ElderCare Connect',
                  textAlign: TextAlign.center,
                  textScaler: TextScaler.linear(_fontScale),
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 28),

                // ====================================
                // HIGH CONTRAST
                // ====================================
                Card(
                  color: Colors.white,
                  child: SwitchListTile(
                    activeThumbColor: primary,
                    title: const Text(
                      'High Contrast',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Use stronger colors for easier reading.',
                    ),
                    value: _highContrast,
                    onChanged: _saving
                        ? null
                        : (value) {
                            setState(() {
                              _highContrast = value;
                            });
                          },
                  ),
                ),

                const SizedBox(height: 12),

                // ====================================
                // VOICE PROMPTS
                // ====================================
                Card(
                  color: Colors.white,
                  child: SwitchListTile(
                    activeThumbColor: primary,
                    title: const Text(
                      'Voice Prompts',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Save preference for spoken instructions. '
                      'Voice guidance is coming later.',
                    ),
                    value: _voicePrompts,
                    onChanged: _saving
                        ? null
                        : (value) {
                            setState(() {
                              _voicePrompts = value;
                            });
                          },
                  ),
                ),

                const SizedBox(height: 12),

                // ====================================
                // REDUCED MOTION
                // ====================================
                Card(
                  color: Colors.white,
                  child: SwitchListTile(
                    activeThumbColor: primary,
                    title: const Text(
                      'Reduce Motion',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Save preference for fewer animations.',
                    ),
                    value: _reducedMotion,
                    onChanged: _saving
                        ? null
                        : (value) {
                            setState(() {
                              _reducedMotion = value;
                            });
                          },
                  ),
                ),

                const SizedBox(height: 24),

                // ====================================
                // LANGUAGE
                // ====================================
                Card(
                  color: Colors.white,
                  child: const ListTile(
                    leading: Icon(Icons.language, color: primary),
                    title: Text('Language'),
                    subtitle: Text('English'),
                    trailing: Icon(Icons.check_circle),
                  ),
                ),

                const SizedBox(height: 28),

                // ====================================
                // SAVE BUTTON
                // ====================================
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(
                      _saving ? 'Saving...' : 'Save Preferences',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
