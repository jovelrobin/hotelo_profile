import 'package:flutter/material.dart';

void showUnlockCandidateBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.0),
            topRight: Radius.circular(32.0),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Handle Indicator
              Center(
                child: Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
              const SizedBox(height: 24.0),

              // Title
              const Text(
                'Unlock R***** S*****',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 10.0),

              // Subtitle
              Text(
                'Once unlocked, this candidate is saved into your pipeline forever.',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 24.0),

              // Feature List
              _buildFeatureRow(
                iconData: Icons.person_outline,
                backgroundColor: Colors.blue.withAlpha(20),
                iconColor: Colors.blue[700]!,
                child: const Text(
                  'Full name & photo',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              _buildFeatureRow(
                iconData: Icons.phone_outlined,
                backgroundColor: Colors.amber.withAlpha(20),
                iconColor: Colors.amber[800]!,
                child: const Text(
                  'Direct phone — call or WhatsApp',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              _buildFeatureRow(
                iconData: Icons.assignment_outlined,
                backgroundColor: Colors.orange.withAlpha(20),
                iconColor: Colors.orange[800]!,
                child: const Text(
                  'Complete work history & references',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              _buildFeatureRow(
                iconData: Icons.folder_open_outlined,
                backgroundColor: Colors.grey.withAlpha(30),
                iconColor: Colors.grey[700]!,
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 16, color: Colors.black),
                    children: [
                      TextSpan(text: 'Saved into '),
                      TextSpan(
                        text: 'My Candidates',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20.0),

              // Credit Info Banner
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.star, color: Colors.white, size: 14),
                    ),
                    const SizedBox(width: 12.0),
                    const Text(
                      '1 credit',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        children: const [
                          TextSpan(text: "You'll have "),
                          TextSpan(
                            text: '23 left',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20.0),

              // CTA Action Button
              ElevatedButton(
                onPressed: () {
                  // Handle unlock action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE87A32), // Vibrant Orange
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28.0),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Unlock & Contact',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16.0),

              // Refund Footer Note
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.refresh, color: Colors.green, size: 16),
                  const SizedBox(width: 4.0),
                  Text(
                    'Credit refunded if number is invalid',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildFeatureRow({
  required IconData iconData,
  required Color backgroundColor,
  required Color iconColor,
  required Widget child,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10.0),
    child: Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(iconData, color: iconColor, size: 22),
        ),
        const SizedBox(width: 16.0),
        Expanded(child: child),
      ],
    ),
  );
}