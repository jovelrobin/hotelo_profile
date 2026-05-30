import 'package:flutter/material.dart';
import 'package:other/%20component/MyColumn.dart';
import 'package:other/%20component/MyContainer.dart';

import '../ component/CustomContainer.dart' hide MyContainer;

class MyWidgets extends StatefulWidget {
  const MyWidgets({super.key});

  @override
  State<MyWidgets> createState() => _MyWidgetsState();
}

class _MyWidgetsState extends State<MyWidgets> {

  List<String> emoji = ['👥', '🏫', '⚡️'];
  List<String> titles = ['12K+', '340+', '48h'];
  List<String> sub_titles_1 = ['Active Job', 'Hotels&', 'Avg. First Match'];
  List<String> sub_titles_2 = ['Seekers', 'Restraurents', ''];

  int _selectedIndex = 0;

  // List of screens to display
  final List<Widget> _pages = [
    Center(child: Text('Home Page')),
    Center(child: Text('MyJob Page')),
    Center(child: Text('Gallery Page')),
    Center(child: Text('Business Page')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              width: MediaQuery.of(context).size.width,
              height: 120,
              decoration: BoxDecoration(
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 60,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Hotelo',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orangeAccent,
                        fontSize: 30,
                      ),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                color: Colors.black, // Your chosen color
                                width: 1.0,         // Border thickness
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(Icons.call,
                                  color: Colors.orangeAccent,
                                  ),
                                  Text('Support',
                                  style: TextStyle(
                                    fontSize: 15
                                  ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Icon(Icons.notifications,
                            size: 25,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 650,
              child: ListView(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 650,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                    ),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome to Hotelo',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                        ),
                        RichText(
                          text: TextSpan(
                          style: TextStyle(color: Colors.black, fontSize: 20), // Default style
                          children: <TextSpan>[
                            TextSpan(text: 'Lets get you ',
                            style: TextStyle(
                              fontWeight: FontWeight.bold, 
                              fontSize: 30// Optional: make it bold
                                  ),
                            ),
                            TextSpan(
                              text: 'hiring🚀',
                              style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold, 
                              fontSize: 30// Optional: make it bold
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.all(10),
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20)
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    child: Row(
                                      children: [
                                        Container(
                                          child: Container(
                                            width: 70,
                                            height: 70,
                                            decoration: BoxDecoration(
                                              color: Colors.amber,
                                              borderRadius: BorderRadius.circular(10),
                                              ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        Container(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('Set up your hiring profile',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 17
                                              ),
                                              ),
                                              Text('3 quick steps'),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 220,
                                          height: 40,
                                          child: Divider(
                                            radius: BorderRadius.circular(20),
                                            thickness: 10,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Text('0% done',
                                        style: TextStyle(
                                          color: const Color.fromARGB(255, 237, 137, 6),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                        ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              child: CircleAvatar(
                                                radius: 35,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            Container(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('Add Your Business',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15
                                                  ),
                                                  ),
                                                  Text('Name,location and establishment'),
                                                  const SizedBox(
                                                    height: 7,
                                                  ),
                                                  Container(
                                          child: Row(
                                            children: [
                                              Icon(Icons.lock_clock,
                                              color: Colors.grey,
                                              ),
                                              Text('-2 min',
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(255, 241, 109, 0),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Text('Add Business',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              child: CircleAvatar(
                                                radius: 35,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            Container(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('Upload Logo',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15
                                                  ),
                                                  ),
                                                  Text('Builds Trust - profiles with logos'),
                                                  const SizedBox(
                                                    height: 7,
                                                  ),
                                                  Container(
                                          child: Row(
                                            children: [
                                              Icon(Icons.lock_clock,
                                              color: Colors.grey,
                                              ),
                                              Text('-1 min',
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(255, 241, 109, 0),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Text('Upload Logo',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              child: CircleAvatar(
                                                radius: 35,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            Container(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('Add Your Business',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15
                                                  ),
                                                  ),
                                                  Text('Name,location and establishment'),
                                                  const SizedBox(
                                                    height: 7,
                                                  ),
                                                  Container(
                                          child: Row(
                                            children: [
                                              Icon(Icons.lock_clock,
                                              color: Colors.grey,
                                              ),
                                              Text('-2 min',
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(255, 241, 109, 0),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Text('Add Business',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        
                                      ],
                                    ),
                                  ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                      ),
                    ),
                  ),
        Container(
        width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 40,
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyContainer(
                    title: titles[0],
                    emojis: emoji[0],
                    sub_title_1: sub_titles_1[0],
                    sub_title_2: sub_titles_2[0], 
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  MyContainer(
                    title: titles[1],
                    emojis: emoji[1],
                    sub_title_1: sub_titles_1[1],
                    sub_title_2: sub_titles_2[1], 
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  MyContainer(
                    title: titles[2],
                    emojis: emoji[2],
                    sub_title_1: sub_titles_1[2],
                    sub_title_2: sub_titles_2[2], 
              ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('⚡️ What You\'ll Unlock',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  MyColumn(),
                  const SizedBox(
                    height: 20,
                  ),
                  MyColumn(),
                ],
              ),
            ),
          ],
        ),
      ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'MyJob'),
          BottomNavigationBarItem(icon: Icon(Icons.photo), label: 'Gallery'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
      ),
    );
  }
}




