import 'package:flutter/material.dart';

class ElderProfileScreen extends StatefulWidget {
  const ElderProfileScreen({super.key});

  @override
  State<ElderProfileScreen> createState() => _ElderProfileScreenState();
}

class _ElderProfileScreenState extends State<ElderProfileScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  final TextEditingController _nameController = TextEditingController(
    text: 'Mukamana Alice',
  );
  final TextEditingController _phoneController = TextEditingController(
    text: '+250 788 123 456',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'alice@example.com',
  );
  final TextEditingController _locationController = TextEditingController(
    text: 'Kigali, Rwanda',
  );
  final TextEditingController _emergencyNameController = TextEditingController(
    text: 'Marie Mukamana',
  );
  final TextEditingController _emergencyPhoneController = TextEditingController(
    text: '+250 722 123 456',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    super.dispose();
  }

  Future<void> _editProfile() async {
    final formKey = GlobalKey<FormState>();

    final controllers = [
      _nameController,
      _phoneController,
      _emailController,
      _locationController,
      _emergencyNameController,
      _emergencyPhoneController,
    ];

    final temporaryValues = controllers
        .map((controller) => TextEditingController(text: controller.text))
        .toList();

    final fields = [
      ('Full name', Icons.person_outline),
      ('Phone number', Icons.phone_outlined),
      ('Email address', Icons.email_outlined),
      ('Location', Icons.location_on_outlined),
      ('Emergency contact name', Icons.contact_emergency_outlined),
      ('Emergency contact phone', Icons.phone_in_talk_outlined),
    ];

    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit personal information'),
          content: SizedBox(
            width: 420,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(fields.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: TextFormField(
                        controller: temporaryValues[index],
                        keyboardType: index == 2
                            ? TextInputType.emailAddress
                            : (index == 1 || index == 5)
                            ? TextInputType.phone
                            : TextInputType.text,
                        decoration: InputDecoration(
                          labelText: fields[index].$1,
                          prefixIcon: Icon(fields[index].$2),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'This field is required';
                          }

                          if (index == 2 &&
                              !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                  .hasMatch(value.trim())) {
                            return 'Enter a valid email address';
                          }

                          return null;
                        },
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save changes'),
            ),
          ],
        );
      },
    );

    if (shouldSave == true && mounted) {
      setState(() {
        for (var i = 0; i < controllers.length; i++) {
          controllers[i].text = temporaryValues[i].text.trim();
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated locally.'),
          backgroundColor: primaryColor,
        ),
      );
    }

    for (final controller in temporaryValues) {
      controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        actions: [
          IconButton(
            onPressed: _editProfile,
            tooltip: 'Edit profile',
            icon: const Icon(Icons.edit_outlined, color: primaryColor),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileHeader(),
                  const SizedBox(height: 22),
                  _buildPersonalInformation(),
                  const SizedBox(height: 18),
                  _buildEmergencyContact(),
                  const SizedBox(height: 18),
                  _buildAccountInformation(),
                  const SizedBox(height: 22),
                  _buildEditButton(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 53,
                backgroundColor: const Color(0xFFE2F2EF),
                child: const Icon(Icons.person, color: primaryColor, size: 62),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    size: 17,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _nameController.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _emailController.text,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F5EF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 17,
                  color: Color(0xFF21865B),
                ),
                SizedBox(width: 6),
                Text(
                  'Elder account',
                  style: TextStyle(
                    color: Color(0xFF21865B),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInformation() {
    return _sectionCard(
      title: 'Personal information',
      subtitle: 'Your basic contact and location details',
      child: Column(
        children: [
          _informationRow(
            Icons.person_outline,
            'Full name',
            _nameController.text,
          ),
          _informationRow(
            Icons.phone_outlined,
            'Phone number',
            _phoneController.text,
          ),
          _informationRow(
            Icons.email_outlined,
            'Email address',
            _emailController.text,
          ),
          _informationRow(
            Icons.location_on_outlined,
            'Location',
            _locationController.text,
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContact() {
    return _sectionCard(
      title: 'Emergency contact',
      subtitle: 'Someone who can be contacted when needed',
      child: Column(
        children: [
          _informationRow(
            Icons.person_outline,
            'Contact name',
            _emergencyNameController.text,
          ),
          _informationRow(
            Icons.phone_in_talk_outlined,
            'Phone number',
            _emergencyPhoneController.text,
          ),
        ],
      ),
    );
  }

  Widget _buildAccountInformation() {
    return _sectionCard(
      title: 'Account information',
      subtitle: 'Your ElderCare Connect account',
      child: Column(
        children: [
          _informationRow(Icons.badge_outlined, 'Account type', 'Elder'),
          _informationRow(
            Icons.calendar_today_outlined,
            'Member since',
            'October 2026',
          ),
          _informationRow(Icons.shield_outlined, 'Account status', 'Active'),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  Widget _informationRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263B38),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: _editProfile,
        icon: const Icon(Icons.edit_outlined),
        label: const Text(
          'Edit personal information',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
