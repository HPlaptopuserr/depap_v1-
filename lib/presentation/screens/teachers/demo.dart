import 'package:flutter/material.dart';

class TeachersScreen extends StatelessWidget {
  const TeachersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, 
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
       
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue[100], 
                shape: BoxShape.circle,
              ),
            ),

            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                'assets/img/image.png',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
