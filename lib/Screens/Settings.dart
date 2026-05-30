import 'package:flutter/material.dart';
import 'package:other/%20component/Account.dart';
import 'package:other/%20component/Boxes.dart';
import 'package:other/%20component/Business.dart';
import 'package:other/%20component/Legal.dart';
import 'package:other/%20component/MyWiget.dart';
import 'package:other/%20component/Preference.dart';
import 'package:other/%20component/Support.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              height: 60,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 45, width: 45,
                      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.arrow_back),
                    ),
                  ),
                  const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  const SizedBox(width: 45), // Balances the back button for centering
                ],
              ),
            ), 
            
            
                  const SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                      height: 75,
                      width: 75,
                      decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.orange.shade300,
                          width: 2.0,
                        ),
                      ),
                      child: Center(
                        child: Text('TC',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Taooz Cafe',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                        ),
                        Row(
                          children: [
                            Text('Manager ',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                            ),
                            Text('. ',
                            style: TextStyle(
                              fontSize: 16,
                            ),),
                            Text('Malapuram'),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.shopping_bag,
                            size: 17,
                            ),
                            Text('Restaurant',),
                            Text('.'),
                            Text('Free Plan'),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              height: 100,
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                      height: 75,
                      width: 75,
                      decoration: BoxDecoration(
                        color: Colors.deepOrangeAccent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.deepOrangeAccent,
                          width: 2.0,
                        ),
                      ),
                      child: Center(
                        child: Icon(Icons.safety_check),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hiring Tips',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                        ),
                        Row(
                          children: [
                            Text('Get more applicants faster',
                            style: TextStyle(
                              fontSize: 16,
                              overflow: TextOverflow.ellipsis
                            ),
                            ),
                            
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            //need to delete
            Container(
              margin: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PREFERENCES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  ),
                ],
              ),
            ),
            Preference(),
            Container(
              margin: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('BUSINESS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  ),
                ],
              ),
            ),
            Business(),
            Container(
              margin: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SUPPORT',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  ),
                ],
              ),
            ),
            Support(),
            Container(
              margin: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LEGAL',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  ),
                ],
              ),
            ),
            Legal(),
            Container(
              margin: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ACCOUNT',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                  ),
                ],
              ),
            ),
            Account(),
                
          ],
        ),
      ),
    );
  }
}