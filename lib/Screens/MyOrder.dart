import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:other/store/counter.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({super.key});

  @override
  State<MyOrder> createState() => _MyOrderState();
}

class _MyOrderState extends State<MyOrder> {

  List<String> heading = ['Chicken Biriyani', 'Crust Supreme', 'Gleam Breeze'];
  List<String> sub_heading = ['360g', '450g', '0.360L'];

  final counter = Counter();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          children: [
            const SizedBox(
              height: 50,
            ),
            Container(
              margin: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('FOODLY',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                    color: const Color.fromARGB(255, 212, 151, 146),
                  ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.shopping_bag,
                      color: Colors.red,
                      size: 30,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Icon(Icons.menu,
                  color: Colors.black,
                  size: 30,
                  ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('My Order',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  ),
                  Text('3 Positions')
                ],
              ),
            ),
            // const SizedBox(
            //   height: 10,
            // ),
            Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 0,
              ),
              width: MediaQuery.of(context).size.width,
              height: 440,
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: ListView.builder(
                itemCount: heading.length,
                itemBuilder: (context, index){
                return Container(
                  height: 110,
                  width: 60,
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  padding: EdgeInsets.only(
                    left: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey[200],
                        radius: 45,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        padding: EdgeInsets.only(
                          top: 20,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${heading[index]}'),
                            Text('${sub_heading[index]}'),
                            const SizedBox(
                              height: 20,
                            ),
                            Text('\$450',
                            style: TextStyle(
                              color: Colors.red,
                            ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 40,
                      ),
                      Container(
                        padding: EdgeInsets.only(
                          top: 50
                        ),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                counter.increment();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(Icons.add),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Observer(builder: (_){
                              return Text('${counter.count}');
                            },
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                counter.reset();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(Icons.exposure_minus_1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Divider()),
            const SizedBox(
              height: 5,
            ),
            Container(
              margin: EdgeInsets.only(
                left: 25,
                right: 25,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('PROMOCODE'),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 5,
                      bottom: 5,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.card_giftcard),
                        const SizedBox(
                          width: 3,
                        ),
                        Text('bato',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        ),
                        Icon(Icons.add),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Divider()),
            Container(
              margin: EdgeInsets.only(
                left: 30,
                right: 30,
                top: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('DISCOUNT'),
                  Text('-10%'),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 30,
                right: 30,
                top: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('DELIVERY'),
                  Text('FREE'),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 30,
                right: 30,
                top: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  Text('\$12.5',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(30),
              ),
              margin: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Center(
                child: Text('Confirm Order',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}