import 'package:flutter/material.dart';
import 'package:other/%20component/CustomContainer.dart';

class GoodDay extends StatefulWidget {
  const GoodDay({super.key});

  @override
  State<GoodDay> createState() => _GoodDayState();
}

class _GoodDayState extends State<GoodDay> {

  List<String> second = ['Find Flight', 'Stay Spot', 'Hire Vehicle'];
  List<IconData> icons = [Icons.flight, Icons.favorite, Icons.train];
  List<Color> colors = [Colors.green.shade300, Colors.pink.shade300, Colors.blue.shade300];

  int _selectedIndex = 0;

  // The 4 screens associated with your 4 tabs
  static const List<Widget> _screens = <Widget>[
    Center(child: Text('Home Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Explore Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Trip Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Profile Screen', style: TextStyle(fontSize: 24))),
  ];

  // Logic to update the index when a tab is tapped
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(
                        left: 20
                      ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 70,
                        ),
                        Text('Good Day',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                        ),
                        Text('Welcome to Cesta Trip'),
                      ],
                    ),
                  ),),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(
                        top: 72,
                        left: 90,
                      ),
                      child: Icon(Icons.account_circle_outlined,
                      size: 45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              height: 140,
              width: MediaQuery.of(context).size.width,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: second.length,
                itemBuilder: (context, index){
                return MyContainer(
                first_text: 'Today',
                second_text: '${second[index]}',
                icons: icons[index],
                colors: colors[index],
                );
              }),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey[300],
              ),
              child: TextField(
                decoration: InputDecoration(
                filled: false,
                hintText: 'Ask Cesta for....',
                prefixIcon: Icon(Icons.chat),
                border: OutlineInputBorder(
                borderSide: BorderSide.none, // No visible line
                borderRadius: BorderRadius.circular(20), // Keeps the shape
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Text('In Seasons Guide',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              height: 320,
              width: MediaQuery.of(context).size.width - 40,
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Use fixed for 4+ items
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: 'Trip'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      
    );
  }
}