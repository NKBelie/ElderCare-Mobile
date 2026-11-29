import 'dart:async';
import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/accessibility_settings.dart';
import '../../models/check_in.dart';
import '../../models/check_in_schedule.dart';
import '../../repositories/accessibility_settings_repository.dart';
import '../../repositories/check_in_repository.dart';
import '../../repositories/check_in_schedule_repository.dart';
import 'accessibility_settings_screen.dart';
import 'check_in_history_screen.dart';
import 'my_family_screen.dart';

class ElderHomeScreen extends StatefulWidget {
  const ElderHomeScreen({super.key});

  @override
  State<ElderHomeScreen> createState() => _ElderHomeScreenState();
}

class _ElderHomeScreenState extends State<ElderHomeScreen> {
  static const _teal = Color(0xFF087F70);
  static const _deepTeal = Color(0xFF005A4F);
  static const _heading = Color(0xFF174D42);
  static const _background = Color(0xFFF3F8F5);

  final _checkInRepository = CheckInRepository();
  final _scheduleRepository = CheckInScheduleRepository();
  final _accessibilityRepository = AccessibilitySettingsRepository();

  late final String _userId;
  late Future<CheckInSchedule?> _scheduleFuture;
  late Stream<CheckIn?> _checkInStream;
  late Stream<AccessibilitySettings?> _accessibilityStream;
  late String _currentDate;
  Timer? _clockTimer;
  bool _saving = false;

  DateTime get _kigaliNow =>
      DateTime.now().toUtc().add(const Duration(hours: 2));

  String _dateKey(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';

  @override
  void initState() {
    super.initState();
    _userId = FirebaseAuth.instance.currentUser!.uid;
    _currentDate = _dateKey(_kigaliNow);
    _scheduleFuture = _scheduleRepository.get(_userId);
    _checkInStream = _checkInRepository.watch('${_userId}_$_currentDate');
    _accessibilityStream = _accessibilityRepository.watch(_userId);

    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!mounted) return;
      final today = _dateKey(_kigaliNow);
      setState(() {
        if (today != _currentDate) {
          _currentDate = today;
          _checkInStream = _checkInRepository.watch('${_userId}_$_currentDate');
        }
      });
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  void _refresh() {
    setState(() {
      _currentDate = _dateKey(_kigaliNow);
      _scheduleFuture = _scheduleRepository.get(_userId);
      _checkInStream = _checkInRepository.watch('${_userId}_$_currentDate');
    });
  }

  Future<void> _checkIn() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final created = await _checkInRepository.recordSelfCheckIn(_userId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            created
                ? 'Your check-in has been saved.'
                : 'You have already checked in today.',
          ),
        ),
      );
      _refresh();
    } catch (error) {
      debugPrint('Check-in write failed: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to save your check-in. Please try again.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _openHistory() => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const CheckInHistoryScreen()),
  );

  void _openFamily() => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const MyFamilyScreen()),
  );

  void _openAccessibility() => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const ElderAccessibilitySettingsScreen()),
  );

  String _formatTime(int minuteOfDay) {
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final period = hour >= 12 ? 'PM' : 'AM';
    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }

  Widget _checkInCard(CheckInSchedule schedule, {required bool highContrast}) {
    final accent = highContrast ? _deepTeal : _teal;
    final textColor = highContrast ? Colors.black : _heading;

    return StreamBuilder<CheckIn?>(
      stream: _checkInStream,
      builder: (context, snapshot) {
        final now = _kigaliNow;
        final minute = now.hour * 60 + now.minute;
        final withinWindow =
            schedule.enabled &&
            minute >= schedule.startMinuteOfDay &&
            minute < schedule.endMinuteOfDay;
        final loading = snapshot.connectionState == ConnectionState.waiting;
        final failed = snapshot.hasError;
        final checkedIn = !failed && !loading && snapshot.data != null;
        final canCheckIn =
            !loading && !failed && !checkedIn && withinWindow && !_saving;

        final String status;
        if (failed) {
          status = 'Status unavailable';
          debugPrint('Check-in read failed: ${snapshot.error}');
        } else if (loading) {
          status = 'Loading status';
        } else if (checkedIn) {
          status = 'Checked in';
        } else if (withinWindow) {
          status = 'Ready to check in';
        } else {
          status = 'Check-in window closed';
        }

        return Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: BorderSide(
              color: highContrast ? Colors.black : const Color(0xFFE0EBE5),
              width: highContrast ? 2 : 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Today's Check-in",
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  status,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: failed ? Colors.red.shade800 : textColor,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.access_time, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${_formatTime(schedule.startMinuteOfDay)} – '
                        '${_formatTime(schedule.endMinuteOfDay)}',
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 148,
                  child: FilledButton(
                    onPressed: canCheckIn ? _checkIn : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: checkedIn
                          ? const Color(0xFFD7EFE3)
                          : const Color(0xFFE2E7E4),
                      disabledForegroundColor: checkedIn
                          ? _deepTeal
                          : Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          checkedIn ? Icons.check_circle : Icons.favorite,
                          size: 44,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          checkedIn
                              ? 'CHECKED IN'
                              : _saving
                              ? 'SAVING...'
                              : 'I AM FINE',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  failed
                      ? 'We could not verify your status. Try again.'
                      : loading
                      ? 'Checking your saved check-in...'
                      : checkedIn
                      ? 'A check-in record was found for today.'
                      : withinWindow
                      ? 'Tap once to let your family know you are fine.'
                      : 'Your scheduled check-in window is closed.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: textColor),
                ),
                if (failed) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _refresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required VoidCallback? onTap,
    required bool highContrast,
  }) {
    final accent = highContrast ? _deepTeal : _teal;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          constraints: const BoxConstraints(minHeight: 82),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: highContrast ? Colors.black : const Color(0xFFE0EBE5),
              width: highContrast ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: accent, size: 32),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: highContrast ? Colors.black : _heading,
                        fontWeight: FontWeight.w600,
                        fontSize: 17,
                      ),
                    ),
                    if (onTap == null)
                      const Text('Coming soon', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              if (onTap != null) Icon(Icons.chevron_right, color: accent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dashboard(AccessibilitySettings? settings) {
    final highContrast = settings?.highContrast ?? false;
    final guided = settings?.mode == AccessibilityMode.guided;
    final accent = highContrast ? _deepTeal : _teal;
    final foreground = highContrast ? Colors.black : _heading;
    final pageBackground = highContrast ? Colors.white : _background;

    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        backgroundColor: pageBackground,
        foregroundColor: foreground,
        title: const Text(
          'ElderCare Connect',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Accessibility settings',
            onPressed: _openAccessibility,
            icon: Icon(Icons.accessibility_new, color: accent),
          ),
          IconButton(
            tooltip: 'Refresh dashboard',
            onPressed: _refresh,
            icon: Icon(Icons.refresh, color: accent),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: Icon(Icons.logout, color: accent),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<CheckInSchedule?>(
          future: _scheduleFuture,
          builder: (context, snapshot) {
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  guided ? 'Daily Check-in' : 'Welcome Home!',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: foreground,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  guided
                      ? 'One simple step to stay connected.'
                      : "It's a good day to stay connected.",
                  style: TextStyle(fontSize: 16, color: foreground),
                ),
                const SizedBox(height: 24),
                if (snapshot.connectionState != ConnectionState.done)
                  const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (snapshot.hasError || snapshot.data == null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'Unable to load your check-in schedule.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: _refresh,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Try Again'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  _checkInCard(snapshot.data!, highContrast: highContrast),
                const SizedBox(height: 26),
                Text(
                  guided ? 'Next Actions' : 'Quick Access',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: foreground,
                  ),
                ),
                const SizedBox(height: 14),
                _actionTile(
                  icon: Icons.history,
                  title: 'Check-in History',
                  onTap: _openHistory,
                  highContrast: highContrast,
                ),
                const SizedBox(height: 12),
                _actionTile(
                  icon: Icons.family_restroom,
                  title: 'My Family',
                  onTap: _openFamily,
                  highContrast: highContrast,
                ),
                if (!guided) ...[
                  const SizedBox(height: 12),
                  _actionTile(
                    icon: Icons.notifications_outlined,
                    title: 'Alerts',
                    onTap: null,
                    highContrast: highContrast,
                  ),
                  const SizedBox(height: 12),
                  _actionTile(
                    icon: Icons.accessibility_new,
                    title: 'Accessibility',
                    onTap: _openAccessibility,
                    highContrast: highContrast,
                  ),
                ],
                if (guided) ...[
                  const SizedBox(height: 14),
                  TextButton.icon(
                    onPressed: _openAccessibility,
                    icon: const Icon(Icons.settings_accessibility),
                    label: const Text('Change accessibility preferences'),
                  ),
                ],
                const SizedBox(height: 26),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AccessibilitySettings?>(
      stream: _accessibilityStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint('Accessibility settings read failed: ${snapshot.error}');
        }
        final settings = snapshot.hasError ? null : snapshot.data;

        // Respect whichever setting is larger: system or in-app preference.
        final systemScale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final chosenScale = settings?.fontScale ?? 1.0;
        final effectiveScale = math.max(systemScale, chosenScale);

        final original = MediaQuery.of(context);
        return MediaQuery(
          data: original.copyWith(
            textScaler: TextScaler.linear(effectiveScale),
          ),
          child: _dashboard(settings),
        );
      },
    );
  }
}
