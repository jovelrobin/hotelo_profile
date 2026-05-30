import 'package:flutter/material.dart';
import 'package:other/%20component/Boxes.dart';
import 'package:other/Screens/Settings.dart';

class SettingData {
  final String title;
  final String subTitle;
  final IconData icon;
  final Color themeColor;
  final String? section;

  SettingData({
    required this.title, 
    required this.subTitle, 
    required this.icon, 
    required this.themeColor, 
    this.section,
  });
}

class Preference extends StatefulWidget {
  
  const Preference({
    super.key,
    });

  @override
  State<Preference> createState() => _PreferenceState();
}

class _PreferenceState extends State<Preference> {
  final List<SettingData> settingsList = [
    SettingData(section: 'Preference', title: 'Taooz Cafe', subTitle: 'Manager', icon: Icons.store, themeColor: Colors.orange),
    SettingData(title: 'Notifications', subTitle: 'New applicants, messages', icon: Icons.notifications, themeColor: Colors.orange),
    SettingData(title: 'App Language', subTitle: 'Malayalam', icon: Icons.language, themeColor: Colors.orange),
    
    // SettingData(section: 'Business', title: 'Manage Jobs', subTitle: 'Active Listings, drafts', icon: Icons.work_outline, themeColor: Colors.orange),
    // SettingData(title: 'Credits & Billing', subTitle: 'Balance, Top-Up, History', icon: Icons.account_balance_wallet_outlined, themeColor: Colors.orange),
    // SettingData(title: 'Upgrade Plan', subTitle: 'Unlock Candidate Search, filters', icon: Icons.rocket_launch_outlined, themeColor: Colors.orange),
    
    // SettingData(section: 'Support', title: 'Help & FAQ', subTitle: '', icon: Icons.help_outline, themeColor: Colors.blue),
    // SettingData(title: 'Contact Us', subTitle: '', icon: Icons.support_agent, themeColor: Colors.blue),
    // SettingData(title: 'Rate Hotelo', subTitle: '', icon: Icons.star_border, themeColor: Colors.blue),
    // SettingData(title: 'Share the app', subTitle: '', icon: Icons.share_outlined, themeColor: Colors.blue),
    
    // SettingData(section: 'LEGAL', title: 'Privacy Policy', subTitle: '', icon: Icons.gavel, themeColor: Colors.grey),
    // SettingData(title: 'Terms of Use', subTitle: '', icon: Icons.description_outlined, themeColor: Colors.grey),
    
    // SettingData(section: 'ACCOUNT', title: 'Log Out', subTitle: '', icon: Icons.logout, themeColor: Colors.red),
    // SettingData(title: 'Delete Account', subTitle: 'Permanent, cannot be undone', icon: Icons.delete_forever, themeColor: Colors.red),
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      padding: EdgeInsets.only(
        top: 10,
        bottom: 0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        
      ),
      child: Column(
        children: [
          ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true, // Needed for SingleChildScrollView
              physics: const NeverScrollableScrollPhysics(), // Scroll is handled by parent
              itemCount: settingsList.length,
              itemBuilder: (context, index) {
                final item = settingsList[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Show Section Header if it exists
                    // if (item.section != null)
                    //   Padding(
                    //     padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
                    //     child: Text(
                    //       '',
                    //       style: TextStyle(
                    //         fontWeight: FontWeight.bold,
                    //         fontSize: 14,
                    //         color: item.section == 'ACCOUNT' ? Colors.red : Colors.grey[700],
                    //       ),
                    //     ),
                    //   ),
                    
                    // The Box Widget
                    Boxes(
                      title: item.title,
                      sub_title: item.subTitle,
                      boxColor: item.themeColor.withOpacity(0.15),
                      icons: Icon(item.icon, color: item.themeColor, size: 24),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Divider(
                      thickness: 0.2,
                      color: Colors.grey,
                    ),
                    
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}