import 'package:flutter/material.dart';

class CaregiverProfileScreen extends StatefulWidget {
  const CaregiverProfileScreen({super.key});

  @override
  State<CaregiverProfileScreen> createState() => _CaregiverProfileScreenState();
}

class _CaregiverProfileScreenState extends State<CaregiverProfileScreen> {
  static const Color primary = Color(0xFF087F70);

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController(text: 'Jeanette Uwimana');

  final emailController = TextEditingController(text: 'jeanette@example.com');

  final phoneController = TextEditingController(text: '+250 788 123 456');

  final locationController = TextEditingController(text: 'Kigali, Rwanda');

  final experienceController = TextEditingController(text: '3 years');

  bool editing = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    experienceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        title: const Text('Caregiver Profile'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              if (editing) {
                if (formKey.currentState!.validate()) {
                  setState(() {
                    editing = false;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile updated locally.')),
                  );
                }
              } else {
                setState(() {
                  editing = true;
                });
              }
            },
            child: Text(
              editing ? 'Save' : 'Edit',
              style: const TextStyle(
                color: primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE8ECEF)),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 43,
                    backgroundColor: Color(0xFFE6F4F1),
                    child: Text(
                      'JU',
                      style: TextStyle(
                        color: primary,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    nameController.text,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Caregiver • Sample profile',
                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Personal information',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 13),

            _field('Full name', nameController, Icons.person_outline),

            _field(
              'Email address',
              emailController,
              Icons.email_outlined,
              type: TextInputType.emailAddress,
            ),

            _field(
              'Phone number',
              phoneController,
              Icons.phone_outlined,
              type: TextInputType.phone,
            ),

            _field('Location', locationController, Icons.location_on_outlined),

            _field(
              'Caregiving experience',
              experienceController,
              Icons.work_outline,
            ),

            if (editing)
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    editing = false;
                  });
                },
                child: const Text('Cancel'),
              ),

            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF8F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Keep your contact information up to date '
                      'so administrators and assigned families '
                      'can reach you.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: Color(0xFF385D56),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        enabled: editing,
        keyboardType: type,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label is required';
          }

          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: primary),
          filled: true,
          fillColor: editing ? Colors.white : const Color(0xFFF0F2F3),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
