import 'package:flutter/material.dart';

class CaregiverApprovalScreen extends StatefulWidget {
  const CaregiverApprovalScreen({super.key});

  @override
  State<CaregiverApprovalScreen> createState() =>
      _CaregiverApprovalScreenState();
}

class _CaregiverApprovalScreenState extends State<CaregiverApprovalScreen> {
  static const Color primaryColor = Color(0xFF087F70);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  String _requestStatus = 'pending';

  void _updateRequest(String status) {
    setState(() {
      _requestStatus = status;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == 'approved'
              ? 'Caregiver request approved.'
              : 'Caregiver request declined.',
        ),
        backgroundColor: status == 'approved'
            ? primaryColor
            : Colors.red.shade700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Caregiver Approval',
          style: TextStyle(
            color: Color(0xFF172B2A),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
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
                  _buildIntroduction(),
                  const SizedBox(height: 24),
                  if (_requestStatus == 'pending')
                    _buildPendingRequest()
                  else
                    _buildStatusCard(),
                  const SizedBox(height: 24),
                  _buildSafetyInformation(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your care, your choice',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172B2A),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Review the caregiver information below before deciding '
          'whether to allow them to support you.',
          style: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildPendingRequest() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5EAEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Caregiver request',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
              ),
              _statusBadge('Pending', Colors.orange),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: primaryColor.withValues(alpha: 0.10),
              child: const Icon(Icons.person, color: primaryColor, size: 55),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Jeanette Uwimana',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B2A),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              'Professional Caregiver',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 12),
          _informationRow(
            Icons.email_outlined,
            'Email',
            'jeanette@example.com',
          ),
          _informationRow(Icons.phone_outlined, 'Phone', '+250 788 123 456'),
          _informationRow(
            Icons.location_on_outlined,
            'Location',
            'Kigali, Rwanda',
          ),
          _informationRow(Icons.work_outline, 'Experience', '3 years'),
          _informationRow(
            Icons.calendar_today_outlined,
            'Request date',
            '28 November 2026',
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F8F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: primaryColor, size: 22),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'This caregiver wants to connect with you and '
                    'provide care support. Review the request carefully.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF315C55),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: () => _updateRequest('approved'),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'Approve Caregiver',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: OutlinedButton.icon(
              onPressed: () => _showDeclineDialog(),
              icon: const Icon(Icons.close),
              label: const Text(
                'Decline Request',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red.shade700,
                side: BorderSide(color: Colors.red.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    final bool approved = _requestStatus == 'approved';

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
          Icon(
            approved ? Icons.verified_user : Icons.person_off_outlined,
            size: 65,
            color: approved ? primaryColor : Colors.red.shade600,
          ),
          const SizedBox(height: 16),
          Text(
            approved ? 'Caregiver Approved' : 'Request Declined',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B2A),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            approved
                ? 'You approved Jeanette Uwimana as your caregiver. '
                      'You can now continue to your care experience.'
                : 'You declined Jeanette Uwimana’s caregiver request.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 24),
          if (!approved)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _requestStatus = 'pending';
                  });
                },
                child: const Text('Review Request Again'),
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Continue'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSafetyInformation() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E2B8)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, color: Color(0xFF9A6A12), size: 26),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your safety matters',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF76500C),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Only approve someone you trust. If you do not '
                  'recognize this request, decline it or ask your '
                  'family member for help.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF76500C),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _informationRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 21),
          const SizedBox(width: 12),
          SizedBox(
            width: 105,
            child: Text(
              label,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF263B38),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  void _showDeclineDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Decline caregiver request?'),
          content: const Text(
            'Are you sure you want to decline this caregiver '
            'request? You can review it again later.',
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _updateRequest('declined');
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Decline'),
            ),
          ],
        );
      },
    );
  }
}
