import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/elder_profile.dart';
import '../../repositories/elder_profile_repository.dart';

class ElderProfileSetupScreen extends StatefulWidget {
  final VoidCallback onCompleted;

  const ElderProfileSetupScreen({super.key, required this.onCompleted});

  @override
  State<ElderProfileSetupScreen> createState() =>
      _ElderProfileSetupScreenState();
}

class _ElderProfileSetupScreenState extends State<ElderProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _district = TextEditingController();
  final _sector = TextEditingController();
  final _cell = TextEditingController();
  final _village = TextEditingController();

  final _repository = ElderProfileRepository();

  DateTime? _dateOfBirth;
  ElderGender? _gender;
  LivingArrangement _living = LivingArrangement.withFamily;

  bool _saving = false;

  @override
  void dispose() {
    _district.dispose();
    _sector.dispose();
    _cell.dispose();
    _village.dispose();
    super.dispose();
  }

  Future<void> _chooseBirthDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime(1955),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (selected != null && mounted) {
      setState(() => _dateOfBirth = selected);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _showMessage('Please sign in again.');
      return;
    }

    setState(() => _saving = true);

    try {
      final existing = await _repository.get(user.uid);
      final now = DateTime.now().toUtc();

      final profile = ElderProfile(
        userId: user.uid,
        dateOfBirth: _dateOfBirth,
        gender: _gender,
        district: _district.text.trim(),
        sector: _sector.text.trim(),
        cell: _cell.text.trim().isEmpty ? null : _cell.text.trim(),
        village: _village.text.trim().isEmpty ? null : _village.text.trim(),
        livingArrangement: _living,
        onboardingType: OnboardingType.independent,
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );

      profile.validate();

      if (existing == null) {
        await _repository.create(profile);
      } else {
        await _repository.update(profile);
      }

      if (!mounted) return;
      widget.onCompleted();
    } on FirebaseException catch (e) {
      _showMessage(
        e.code == 'permission-denied'
            ? 'You do not have permission to save this profile.'
            : 'Unable to save profile: ${e.code}',
      );
    } catch (e) {
      _showMessage('Please check your information: $e');
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elder Profile Setup'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const LinearProgressIndicator(value: 1 / 3),
              const SizedBox(height: 16),
              const Text('Step 1 of 3'),
              const SizedBox(height: 12),
              const Text(
                'Tell us about yourself',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'This information helps us personalize '
                'your care experience.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),

              OutlinedButton.icon(
                onPressed: _saving ? null : _chooseBirthDate,
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _dateOfBirth == null
                      ? 'Choose birth date (optional)'
                      : '${_dateOfBirth!.day}/'
                            '${_dateOfBirth!.month}/'
                            '${_dateOfBirth!.year}',
                ),
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<ElderGender>(
                initialValue: _gender,
                decoration: const InputDecoration(
                  labelText: 'Gender (optional)',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: ElderGender.female,
                    child: Text('Female'),
                  ),
                  DropdownMenuItem(
                    value: ElderGender.male,
                    child: Text('Male'),
                  ),
                  DropdownMenuItem(
                    value: ElderGender.other,
                    child: Text('Other'),
                  ),
                  DropdownMenuItem(
                    value: ElderGender.preferNotToSay,
                    child: Text('Prefer not to say'),
                  ),
                ],
                onChanged: _saving
                    ? null
                    : (value) {
                        setState(() => _gender = value);
                      },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _district,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'District',
                  hintText: 'e.g. Rwamagana',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'District is required'
                    : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _sector,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Sector',
                  hintText: 'e.g. Nyakaliro',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Sector is required'
                    : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _cell,
                decoration: const InputDecoration(
                  labelText: 'Cell (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _village,
                decoration: const InputDecoration(
                  labelText: 'Village (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<LivingArrangement>(
                initialValue: _living,
                decoration: const InputDecoration(
                  labelText: 'Living arrangement',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: LivingArrangement.alone,
                    child: Text('I live alone'),
                  ),
                  DropdownMenuItem(
                    value: LivingArrangement.withFamily,
                    child: Text('I live with family'),
                  ),
                  DropdownMenuItem(
                    value: LivingArrangement.withCaregiver,
                    child: Text('I live with a caregiver'),
                  ),
                  DropdownMenuItem(
                    value: LivingArrangement.other,
                    child: Text('Other'),
                  ),
                ],
                onChanged: _saving
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => _living = value);
                        }
                      },
              ),
              const SizedBox(height: 32),

              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _saving ? null : _saveProfile,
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
      ),
    );
  }
}
