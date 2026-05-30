import 'package:flutter/material.dart';

class MyColumn extends StatefulWidget {
  const MyColumn({super.key});

  @override
  State<MyColumn> createState() => _MyColumnState();
}

class _MyColumnState extends State<MyColumn> {
  @override
  Widget build(BuildContext context) {
    return Container(
          padding: EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width - 50,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(
      color: Colors.grey,
      blurRadius: 5.0,
    ),]
          ),
        child: Row(
        children: [
          Container(
              child: Text('📋',
              style: TextStyle(
                fontSize: 45,
              ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
          Container(  
            margin: EdgeInsets.only(
              top: 20,
            ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Title',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              ),
              const SizedBox(
                height: 1,
              ),
              Text('Sub titles'),
            ],
          ),
                    ),
          
        ],
      ),
    );
  }
}