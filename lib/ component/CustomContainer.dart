import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  //const MyContainer({super.key});

  final String first_text;
  final String second_text;
  final IconData icons;
  final Color colors;

  const MyContainer({
    super.key, 
    required this.first_text, 
    required this.second_text, 
    required this.icons,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[300],
      ),
      height: 140,
      width: 140,
      padding: EdgeInsets.only(
        left: 10,
        top: 20,
      ),
      margin: EdgeInsets.all(5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icons,
          color: colors,
          ),
          const SizedBox(
            height: 20,
          ),
          Text('$first_text'),
          Text('$second_text',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          ),

        ],
      ),
    );
  }
}