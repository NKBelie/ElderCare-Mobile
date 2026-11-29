import 'package:flutter/material.dart';

import '../../repositories/elder_profile_repository.dart';
import '../../repositories/accessibility_settings_repository.dart';
import '../../repositories/check_in_schedule_repository.dart';

import 'elder_profile_setup_screen.dart';
import 'accessibility_setup_screen.dart';
import 'check_in_schedule_setup_screen.dart';

import '../elder/elder_home_screen.dart';

class ElderOnboardingFlow extends StatefulWidget {
  final String userId;

  const ElderOnboardingFlow({super.key, required this.userId});

  @override
  State<ElderOnboardingFlow> createState() => _ElderOnboardingFlowState();
}

class _ElderOnboardingFlowState extends State<ElderOnboardingFlow> {
  final _profileRepository = ElderProfileRepository();
  final _accessibilityRepository = AccessibilitySettingsRepository();
  final _scheduleRepository = CheckInScheduleRepository();

  late Future<int> _currentStep;

  @override
  void initState() {
    super.initState();
    _currentStep = _loadStep();
  }

  @override
  void didUpdateWidget(covariant ElderOnboardingFlow oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.userId != widget.userId) {
      _currentStep = _loadStep();
    }
  }

  Future<int> _loadStep() async {
    final profile = await _profileRepository.get(widget.userId);

    if (profile == null) return 1;

    final accessibility = await _accessibilityRepository.get(widget.userId);

    if (accessibility == null) return 2;

    final schedule = await _scheduleRepository.get(widget.userId);

    if (schedule == null) return 3;

    return 4;
  }

  void _refresh() {
    if (!mounted) return;

    setState(() {
      _currentStep = _loadStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int>(
      future: _currentStep,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Unable to load your onboarding progress.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _refresh,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }

        switch (snapshot.data) {
          case 1:
            return ElderProfileSetupScreen(onCompleted: _refresh);

          case 2:
            return AccessibilitySetupScreen(onCompleted: _refresh);

          case 3:
            return CheckInScheduleSetupScreen(onCompleted: _refresh);

          case 4:
            return const ElderHomeScreen();

          default:
            return const Scaffold(
              body: Center(child: Text('Invalid onboarding state')),
            );
        }
      },
    );
  }
}
