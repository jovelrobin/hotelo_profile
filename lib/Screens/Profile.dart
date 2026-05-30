import 'package:flutter/material.dart';
import 'package:other/%20component/ProfileComponents.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FA), // Light grey tone matching screenshots
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            children: [
              const ProfileHeader(),
              const SizedBox(height: 20),
              const CandidateOverview(),
              const SizedBox(height: 20),
              const ContactActions(),
              const SizedBox(height: 16),
              const UtilityActions(),
              const SizedBox(height: 16),

              // Private Notes Card Container
              const ProfileCardSection(
                title: 'Private Notes',
                child: Text(
                  'e.g. "Available weekends. Wants ₹32K.\nAsked about staff meals."',
                  style: TextStyle(fontSize: 15, color: Color(0xFF9CA3AF), height: 1.4, fontWeight: FontWeight.w400),
                ),
              ),
              const SizedBox(height: 16),

              // Skills Wrap Grid Chip Section
              ProfileCardSection(
                title: 'Skills',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSkillTag('Continental'),
                    _buildSkillTag('Italian'),
                    _buildSkillTag('Plating'),
                    _buildSkillTag('Prep leadership'),
                    _buildSkillTag('English'),
                    _buildSkillTag('Hindi'),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Work History Timeline Group Section
              ProfileCardSection(
                title: 'Work History',
                child: Column(
                  children: [
                    _buildJobItem(
                      role: 'Chef de Partie',
                      tenure: '2 yrs',
                      facility: 'The Leela, Mumbai',
                      timeline: '2022 — 2024',
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: Divider(color: Colors.grey[100], height: 1, thickness: 1.5),
                    ),
                    _buildJobItem(
                      role: 'Commis I',
                      tenure: '2 yrs',
                      facility: 'Trident BKC, Mumbai',
                      timeline: '2020 — 2022',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillTag(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        skill,
        style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildJobItem({
    required String role,
    required String tenure,
    required String facility,
    required String timeline,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: '$role · '),
              TextSpan(text: tenure, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$facility · $timeline',
          style: TextStyle(fontSize: 14, color: Colors.grey[500], fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}