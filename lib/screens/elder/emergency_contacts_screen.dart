import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF087F70);
const Color _backgroundColor = Color(0xFFF7F9FA);
const Color _textColor = Color(0xFF243238);
const Color _mutedColor = Color(0xFF718096);

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final List<_EmergencyContact> _contacts = [
    _EmergencyContact(
      name: 'Beatrice Uwase',
      relationship: 'Daughter',
      phone: '+250 788 123 456',
      priority: 1,
      isPrimary: true,
    ),
    _EmergencyContact(
      name: 'Samuel Niyonzima',
      relationship: 'Son',
      phone: '+250 788 234 567',
      priority: 2,
    ),
    _EmergencyContact(
      name: 'Grace Mukamana',
      relationship: 'Neighbour',
      phone: '+250 788 345 678',
      priority: 3,
    ),
  ];

  void _showContactForm({_EmergencyContact? contact}) {
    final nameController = TextEditingController(text: contact?.name ?? '');
    final relationshipController = TextEditingController(
      text: contact?.relationship ?? '',
    );
    final phoneController = TextEditingController(text: contact?.phone ?? '');

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                22,
                20,
                MediaQuery.of(context).viewInsets.bottom + 22,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact == null
                          ? 'Add emergency contact'
                          : 'Edit contact',
                      style: const TextStyle(
                        color: _textColor,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _formField(
                      controller: nameController,
                      label: 'Full name',
                      hint: 'Enter contact name',
                    ),
                    const SizedBox(height: 13),
                    _formField(
                      controller: relationshipController,
                      label: 'Relationship',
                      hint: 'e.g. Daughter, Son, Neighbour',
                    ),
                    const SizedBox(height: 13),
                    _formField(
                      controller: phoneController,
                      label: 'Phone number',
                      hint: '+250 7XX XXX XXX',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          final name = nameController.text.trim();
                          final relationship = relationshipController.text
                              .trim();
                          final phone = phoneController.text.trim();

                          if (name.isEmpty ||
                              relationship.isEmpty ||
                              phone.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please complete all fields.'),
                              ),
                            );
                            return;
                          }

                          setState(() {
                            if (contact == null) {
                              _contacts.add(
                                _EmergencyContact(
                                  name: name,
                                  relationship: relationship,
                                  phone: phone,
                                  priority: _contacts.length + 1,
                                ),
                              );
                            } else {
                              contact.name = name;
                              contact.relationship = relationship;
                              contact.phone = phone;
                            }
                          });

                          Navigator.pop(sheetContext);
                          ScaffoldMessenger.of(this.context).showSnackBar(
                            SnackBar(
                              content: Text(
                                contact == null
                                    ? 'Contact added in this demo.'
                                    : 'Contact updated in this demo.',
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          contact == null ? 'Add contact' : 'Save changes',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      nameController.dispose();
      relationshipController.dispose();
      phoneController.dispose();
    });
  }

  void _deleteContact(_EmergencyContact contact) {
    if (contact.isPrimary) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Set another primary contact before removing this one.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _contacts.remove(contact);
      for (var index = 0; index < _contacts.length; index++) {
        _contacts[index].priority = index + 1;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact removed in this demo.')),
    );
  }

  void _setPrimary(_EmergencyContact contact) {
    setState(() {
      for (final item in _contacts) {
        item.isPrimary = identical(item, contact);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Emergency Contacts',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _textColor,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showContactForm(),
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add contact'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
          children: [
            _buildEmergencyNotice(),
            const SizedBox(height: 22),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Your trusted contacts',
                    style: TextStyle(
                      color: _textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${_contacts.length} contacts',
                  style: const TextStyle(color: _mutedColor, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (_contacts.isEmpty)
              _buildEmptyState()
            else
              ..._contacts.map(_buildContactCard),
            const SizedBox(height: 18),
            _buildEscalationInformation(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyNotice() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4E8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF5D8B7)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, color: Color(0xFFB7791F), size: 27),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your safety network',
                  style: TextStyle(
                    color: _textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'These people can be contacted when you need assistance. '
                  'Keep their phone numbers up to date.',
                  style: TextStyle(
                    color: _mutedColor,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(_EmergencyContact contact) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: contact.isPrimary
              ? _primaryColor.withValues(alpha: 0.35)
              : const Color(0xFFE8EEEE),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: _primaryColor.withValues(alpha: 0.10),
                child: Text(
                  contact.name.isEmpty
                      ? '?'
                      : contact.name.substring(0, 1).toUpperCase(),
                  style: const TextStyle(
                    color: _primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: const TextStyle(
                        color: _textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contact.relationship,
                      style: const TextStyle(color: _mutedColor, fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (contact.isPrimary)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5F2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Primary',
                    style: TextStyle(
                      color: _primaryColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case 'edit':
                      _showContactForm(contact: contact);
                    case 'primary':
                      _setPrimary(contact);
                    case 'delete':
                      _deleteContact(contact);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit contact'),
                  ),
                  if (!contact.isPrimary)
                    const PopupMenuItem(
                      value: 'primary',
                      child: Text('Set as primary'),
                    ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('Remove contact'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Divider(height: 1, color: Color(0xFFEDF0F0)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 17, color: _primaryColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  contact.phone,
                  style: const TextStyle(
                    color: _textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                'Priority ${contact.priority}',
                style: const TextStyle(color: _mutedColor, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEscalationInformation() {
    final ordered = [..._contacts]
      ..sort((a, b) => a.priority.compareTo(b.priority));

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Contact priority order',
            style: TextStyle(
              color: _textColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your trusted contacts are listed in the order they should be '
            'approached.',
            style: TextStyle(color: _mutedColor, fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 14),
          ...ordered.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: _primaryColor.withValues(alpha: 0.10),
                    child: Text(
                      '${contact.priority}',
                      style: const TextStyle(
                        color: _primaryColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${contact.name} · ${contact.relationship}',
                      style: const TextStyle(color: _textColor, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (ordered.isEmpty)
            const Text(
              'No contacts have been added.',
              style: TextStyle(color: _mutedColor, fontSize: 12),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(Icons.contact_phone_outlined, color: _primaryColor, size: 40),
          SizedBox(height: 12),
          Text(
            'No emergency contacts',
            style: TextStyle(color: _textColor, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            'Add a trusted person who can be contacted when you need help.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _mutedColor, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _formField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: _textColor,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 7),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF8FAFA),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color: Color(0xFFE1E8E7)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color: Color(0xFFE1E8E7)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color: _primaryColor, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmergencyContact {
  _EmergencyContact({
    required this.name,
    required this.relationship,
    required this.phone,
    required this.priority,
    this.isPrimary = false,
  });

  String name;
  String relationship;
  String phone;
  int priority;
  bool isPrimary;
}
