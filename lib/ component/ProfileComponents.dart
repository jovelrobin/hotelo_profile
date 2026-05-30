import 'package:flutter/material.dart';

/// 1. Custom Clean Header App Bar
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: const EdgeInsets.only(left: 6),
            icon: const Icon(Icons.arrow_back_ios, size: 16, color: Colors.black87),
            onPressed: () {},
          ),
        ),
        const Text(
          'Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.more_horiz, size: 22, color: Colors.black87),
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}

/// 2. Candidate Overview Section (Avatar, Badges, Expectations)
class CandidateOverview extends StatelessWidget {
  const CandidateOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Linear Gradient Circle Avatar
            Container(
              width: 76,
              height: 76,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFFFFAE77), Color(0xFFF7833C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                'RS',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2E1C0C)),
              ),
            ),
            const SizedBox(width: 16),
            // Information block
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Rajesh Sharma',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Sous Chef · 4 yrs · Andheri · 2.4 km away',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.3),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Expects ₹28K · Joins in 15 days',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Badge Collection Grid/Row
        Row(
          children: [
            _buildVerifyBadge('ID'),
            const SizedBox(width: 8),
            _buildVerifyBadge('Work'),
            const SizedBox(width: 8),
            _buildVerifyBadge('Active today'),
          ],
        ),
      ],
    );
  }

  Widget _buildVerifyBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F7EE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check, size: 14, color: Color(0xFF19B862)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF19B862), fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// 3. Primary Big Action Triggers (Call now / WhatsApp)
class ContactActions extends StatelessWidget {
  const ContactActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Call Action
        Expanded(
          child: Container(
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFFFA7E36),
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {},
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone_in_talk, color: Colors.white, size: 22),
                  SizedBox(width: 8),
                  Text('Call now', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // WhatsApp Action
        Expanded(
          child: Container(
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFF25D366),
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/1200px-WhatsApp.svg.png',
                    height: 20,
                    width: 20,
                    color: Colors.white,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.chat, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 8),
                  const Text('WhatsApp', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 4. Utility Tri-State Layout (Shortlist, Interview, Reject)
class UtilityActions extends StatelessWidget {
  const UtilityActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Shortlisted Active Card
        Expanded(
          child: Container(
            height: 85,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7F2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFA7E36), width: 1.5),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Color(0xFFFFC107), size: 26),
                SizedBox(height: 4),
                Text('Shortlist', style: TextStyle(color: Color(0xFFFA7E36), fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Interview Card
        Expanded(
          child: _buildBaseUtilityCard(
            label: 'Interview',
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.calendar_today, color: Colors.red[300], size: 26),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 6,
                  ),
                  child: Text('17', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey[800])),
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Reject Card
        Expanded(
          child: _buildBaseUtilityCard(
            label: 'Reject',
            child: const Icon(Icons.not_interested, color: Colors.red, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _buildBaseUtilityCard({required String label, required Widget child}) {
    return Container(
      height: 85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          child,
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500, fontSize: 14)),
        ],
      ),
    );
  }
}

/// 5. Standard Profile Module Panel Layout Wrapper
class ProfileCardSection extends StatelessWidget {
  final String title;
  final Widget child;

  const ProfileCardSection({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey[500], letterSpacing: 0.6),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}