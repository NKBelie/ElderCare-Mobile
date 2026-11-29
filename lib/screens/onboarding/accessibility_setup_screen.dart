import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/accessibility_settings.dart';
import '../../repositories/accessibility_settings_repository.dart';

class AccessibilitySetupScreen extends StatefulWidget {
  final VoidCallback onCompleted;

  const AccessibilitySetupScreen({super.key, required this.onCompleted});

  @override
  State<AccessibilitySetupScreen> createState() =>
      _AccessibilitySetupScreenState();
}

class _AccessibilitySetupScreenState extends State<AccessibilitySetupScreen> {
  final _repository = AccessibilitySettingsRepository();

  AccessibilityMode _mode = AccessibilityMode.guided;
  double _fontScale = 1.25;
  bool _highContrast = true;
  bool _voicePrompts = false;
  bool _reducedMotion = true;
  bool _saving = false;

  Future<void> _save() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() => _saving = true);

    try {
      final existing = await _repository.get(user.uid);

      final settings = AccessibilitySettings(
        userId: user.uid,
        mode: _mode,
        fontScale: _fontScale,
        highContrast: _highContrast,
        voicePrompts: _voicePrompts,
        reducedMotion: _reducedMotion,
        languageCode: 'en',
        updatedAt: DateTime.now().toUtc(),
      );

      settings.validate();

      if (existing == null) {
        await _repository.create(settings);
      } else {
        await _repository.update(settings);
      }

      if (!mounted) return;
      widget.onCompleted();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to save preferences: $e')));
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessibility Setup'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const LinearProgressIndicator(value: 2 / 3),
            const SizedBox(height: 16),
            const Text('Step 2 of 3'),
            const SizedBox(height: 12),
            const Text(
              'Make ElderCare comfortable for you',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            RadioGroup<AccessibilityMode>(
              groupValue: _mode,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _mode = value);
                }
              },
              child: const Column(
                children: [
                  RadioListTile<AccessibilityMode>(
                    title: Text('Guided Mode'),
                    subtitle: Text(
                      'Simple steps, large controls, '
                      'and clear instructions.',
                    ),
                    value: AccessibilityMode.guided,
                  ),
                  RadioListTile<AccessibilityMode>(
                    title: Text('Adaptive Mode'),
                    subtitle: Text(
                      'Personalized accessibility '
                      'based on your preferences.',
                    ),
                    value: AccessibilityMode.adaptive,
                  ),
                  RadioListTile<AccessibilityMode>(
                    title: Text('Standard Mode'),
                    subtitle: Text('Regular app navigation.'),
                    value: AccessibilityMode.standard,
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            Text(
              'Text size: ${_fontScale.toStringAsFixed(2)}x',
              style: const TextStyle(fontSize: 18),
            ),
            Slider(
              value: _fontScale,
              min: 1.0,
              max: 2.0,
              divisions: 4,
              label: '${_fontScale.toStringAsFixed(2)}x',
              onChanged: _saving
                  ? null
                  : (value) {
                      setState(() => _fontScale = value);
                    },
            ),

            SwitchListTile(
              title: const Text('High contrast'),
              subtitle: const Text('Make text and controls easier to see.'),
              value: _highContrast,
              onChanged: _saving
                  ? null
                  : (value) {
                      setState(() => _highContrast = value);
                    },
            ),

            SwitchListTile(
              title: const Text('Voice prompts'),
              subtitle: const Text('Enable spoken guidance when available.'),
              value: _voicePrompts,
              onChanged: _saving
                  ? null
                  : (value) {
                      setState(() => _voicePrompts = value);
                    },
            ),

            SwitchListTile(
              title: const Text('Reduce animations'),
              value: _reducedMotion,
              onChanged: _saving
                  ? null
                  : (value) {
                      setState(() => _reducedMotion = value);
                    },
            ),

            const SizedBox(height: 16),
            const Text('Language: English'),
            const SizedBox(height: 24),

            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const CircularProgressIndicator()
                    : const Text(
                        'Save and Continue',
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
