import 'package:flutter/material.dart';

class MyContainer extends StatefulWidget {
  //const MyContainer({super.key});

  final String emojis;
  final String title;
  final String sub_title_1;
  final String sub_title_2;

  const MyContainer({
    super.key, 
    required this.emojis,
    required this.title, 
    required this.sub_title_1,
    required this.sub_title_2,
  });

  @override
  State<MyContainer> createState() => _MyContainerState();
}

class _MyContainerState extends State<MyContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('👥',
          style: TextStyle(
            fontSize: 30,
          ),
          ),
          Text('${widget.title}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
          ),
          const SizedBox(
            height: 5,
          ),
          Text('${widget.sub_title_1}'),
          Text('${widget.sub_title_2}'),
        ],
      ),
    );
  }
}