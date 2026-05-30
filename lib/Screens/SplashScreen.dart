import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
  alignment: Alignment.center,
  children: [
    // Base layer (e.g., an image)
    Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 207, 14, 0),
      ),
      child: Container(
        margin: EdgeInsets.only(
          top: 250
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('FOODLY',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 55,
            ),
            ),
          ],
        ),
      ),
    ),
    // Overlaid badge
    Positioned(
      bottom: 0,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 400,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
          top: Radius.elliptical(
              MediaQuery.of(context).size.width, 200.0)),
        ),
        child: Container(
          margin: EdgeInsets.only(
            left: 20,
          ),
          width: MediaQuery.of(context).size.width,
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Text('Hungry?',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 203, 14, 1),
                      fontWeight: FontWeight.w900,
                      fontSize: 27,
                    ),
                    ),
                    Text('Get It Fast',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 27,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                Text('Fast,fresh, and just the way you like it'),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  width: 190,
                  padding: EdgeInsets.all(5),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.all(5),
                        child: Icon(Icons.shopping_bag,
                        color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Text('Order Now'),
                      const SizedBox(
                        width: 20,
                      ),
                      Icon(Icons.arrow_forward),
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
      ),
    ),
  ],
  ),
        );
      
    
  }
}