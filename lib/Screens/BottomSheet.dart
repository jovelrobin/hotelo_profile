import 'package:flutter/material.dart';
import 'package:other/%20component/BottomSheet.dart';

class BottomSheetScreen extends StatefulWidget {
  const BottomSheetScreen({super.key});

  @override
  State<BottomSheetScreen> createState() => _BottomSheetScreenState();
}

class _BottomSheetScreenState extends State<BottomSheetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => showUnlockCandidateBottomSheet(context),
              child: Text('data'))
          ],
        ),
      ),
    );
  }
  

}




// Helper method to keep code clean and modular for features
