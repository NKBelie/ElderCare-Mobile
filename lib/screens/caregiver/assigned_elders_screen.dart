import 'package:flutter/material.dart';

class AssignedEldersScreen extends StatefulWidget {
  const AssignedEldersScreen({super.key});

  @override
  State<AssignedEldersScreen> createState() => _AssignedEldersScreenState();
}

class _AssignedEldersScreenState extends State<AssignedEldersScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  final TextEditingController _searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<_AssignedElder> elders = [
    _AssignedElder(
      name: 'Marie Uwimana',
      age: 72,
      location: 'Kigali, Gasabo',
      phone: '+250 788 123 456',
      status: 'Checked in',
      lastCheckIn: '8:05 AM',
      initials: 'MU',
      careLevel: 'Regular care',
    ),
    _AssignedElder(
      name: 'Josephine Mukamana',
      age: 68,
      location: 'Kigali, Kicukiro',
      phone: '+250 788 234 567',
      status: 'Missed check-in',
      lastCheckIn: 'Yesterday, 7:00 PM',
      initials: 'JM',
      careLevel: 'Needs attention',
    ),
    _AssignedElder(
      name: 'Jean Baptiste Niyonzima',
      age: 75,
      location: 'Kigali, Nyarugenge',
      phone: '+250 788 345 678',
      status: 'Checked in',
      lastCheckIn: '8:15 AM',
      initials: 'JN',
      careLevel: 'Regular care',
    ),
    _AssignedElder(
      name: 'Agnes Nyirabazungu',
      age: 81,
      location: 'Kigali, Gasabo',
      phone: '+250 788 456 789',
      status: 'Pending',
      lastCheckIn: 'No check-in today',
      initials: 'AN',
      careLevel: 'Regular care',
    ),
  ];

  List<_AssignedElder> get filteredElders {
    final query = _searchController.text.toLowerCase();

    return elders.where((elder) {
      final matchesSearch =
          elder.name.toLowerCase().contains(query) ||
          elder.location.toLowerCase().contains(query);

      final matchesFilter =
          selectedFilter == 'All' ||
          (selectedFilter == 'Needs attention' &&
              elder.status == 'Missed check-in') ||
          (selectedFilter == 'Checked in' && elder.status == 'Checked in') ||
          (selectedFilter == 'Pending' && elder.status == 'Pending');

      return matchesSearch && matchesFilter;
    }).toList();
  }

  int get attentionCount =>
      elders.where((elder) => elder.status == 'Missed check-in').length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Checked in':
        return const Color(0xFF087F70);
      case 'Missed check-in':
        return const Color(0xFFD97706);
      default:
        return const Color(0xFF64748B);
    }
  }

  void _showElderDetails(_AssignedElder elder) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final statusColor = _statusColor(elder.status);

        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: primaryColor.withValues(alpha: 0.12),
                    child: Text(
                      elder.initials,
                      style: const TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          elder.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${elder.age} years old',
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _detailRow(
                Icons.location_on_outlined,
                'Location',
                elder.location,
              ),
              _detailRow(Icons.phone_outlined, 'Phone', elder.phone),
              _detailRow(Icons.access_time, 'Last check-in', elder.lastCheckIn),
              _detailRow(
                Icons.health_and_safety_outlined,
                'Care level',
                elder.careLevel,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  elder.status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 19),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Color(0xFF202B33),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildElderCard(_AssignedElder elder) {
    final statusColor = _statusColor(elder.status);

    return InkWell(
      onTap: () => _showElderDetails(elder),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFFE8ECEF)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: primaryColor.withValues(alpha: 0.10),
                  child: Text(
                    elder.initials,
                    style: const TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        elder.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF202B33),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${elder.age} years • ${elder.location}',
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Icon(Icons.access_time, color: statusColor, size: 16),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    elder.lastCheckIn,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 11,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    elder.status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilter(String filter) {
    final selected = selectedFilter == filter;

    return ChoiceChip(
      label: Text(filter),
      selected: selected,
      onSelected: (_) {
        setState(() {
          selectedFilter = filter;
        });
      },
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      showCheckmark: false,
      side: BorderSide(
        color: selected ? primaryColor : const Color(0xFFE5E7EB),
      ),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF4B5563),
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202B33),
        elevation: 0,
        title: const Text(
          'Assigned Elders',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.people_alt_outlined,
                  color: Colors.white,
                  size: 32,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'My assigned elders',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${elders.length} elders assigned • $attentionCount need attention',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search by name or location',
              prefixIcon: const Icon(Icons.search, color: primaryColor),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(height: 17),
          Wrap(
            spacing: 7,
            children: [
              _buildFilter('All'),
              _buildFilter('Checked in'),
              _buildFilter('Needs attention'),
              _buildFilter('Pending'),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Elder list',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF202B33),
                ),
              ),
              Text(
                '${filteredElders.length} found',
                style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 13),
          if (filteredElders.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(
                    Icons.people_outline,
                    color: Color(0xFF9CA3AF),
                    size: 45,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No elders found',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Try another search or filter.',
                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                  ),
                ],
              ),
            )
          else
            ...filteredElders.map(_buildElderCard),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'Sample elder records for UI demonstration',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _AssignedElder {
  final String name;
  final int age;
  final String location;
  final String phone;
  final String status;
  final String lastCheckIn;
  final String initials;
  final String careLevel;

  const _AssignedElder({
    required this.name,
    required this.age,
    required this.location,
    required this.phone,
    required this.status,
    required this.lastCheckIn,
    required this.initials,
    required this.careLevel,
  });
}
