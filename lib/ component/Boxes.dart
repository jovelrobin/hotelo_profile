// import 'package:flutter/material.dart';

// class Boxes extends StatefulWidget {
//   final String title;
//   final String sub_title;
//   final Widget icons;
//   final Color boxColor; 
//   const Boxes({
//     super.key,
//     required this.title,
//     required this.sub_title,
//     required this.icons,
//     required this.boxColor,
//     });

//   @override
//   State<Boxes> createState() => _BoxesState();
// }

// class _BoxesState extends State<Boxes> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//               padding: EdgeInsets.only(
//                 left: 20,
//                 right: 22,
//               ),
//               margin: EdgeInsets.only(
//                 left: 10,
//                 right: 10,
//               ),
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                       height: 55,
//                       width: 55,
//                       decoration: BoxDecoration(
//                         color: widget.boxColor,
//                         borderRadius: BorderRadius.circular(15),
//                         border: Border.all(
//                           color: widget.boxColor,
//                           width: 2.0,
//                         ),
//                       ),
//                       child: IconTheme(
//                       data: IconThemeData(
//                         color: Colors.grey,
//                         size: 20,
//                       ),
//                     child: widget.icons,),
//                     ),
//                     const SizedBox(
//                       width: 15,
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('${widget.title}',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 17,
//                         ),
//                         ),
//                         Row(
//                           children: [
//                             Text('${widget.sub_title}',
//                             style: TextStyle(
//                               fontSize: 16,
//                             ),
//                             ),
                            
//                           ],
//                         ),
//                       ],
//                     ),
//                     ],
//                   ),
                    
//                     Icon(Icons.arrow_forward_ios),
//                 ],
//               ),

//             );
//   }
// }

import 'package:flutter/material.dart';

class Boxes extends StatelessWidget {
  final String title;
  final String sub_title;
  final Color boxColor;
  final Widget icons;

  const Boxes({
    super.key,
    required this.title,
    required this.sub_title,
    required this.boxColor,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(0),
        
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: icons),
          ),
          const SizedBox(width: 15),
          
          // --- THE FIX: Expanded tells the column not to go off-screen ---
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              //mainAxisSize: MainAxisSize.min,
              
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                if (sub_title.isNotEmpty)
                  Text(
                    sub_title,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                    // This handles long text by adding "..." or wrapping
                    softWrap: true, 
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}