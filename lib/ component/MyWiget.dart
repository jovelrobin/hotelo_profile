import 'package:flutter/material.dart';

class Mywiget extends StatefulWidget {
  const Mywiget({super.key});

  @override
  State<Mywiget> createState() => _MywigetState();
}

class _MywigetState extends State<Mywiget> {
  @override
  Widget build(BuildContext context) {
    return Container(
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

            );
  }
}