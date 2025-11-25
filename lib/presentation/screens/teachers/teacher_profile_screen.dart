import 'package:flutter/material.dart';

class TeachersScreen extends StatelessWidget {
  const TeachersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width * 0.7,
      child: Column(
        children: [
          const SizedBox(height: 150),
          Stack(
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

              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/img/image.png'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Mia Khalifa',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black, 
              fontFamily: 'Roboto',
            ),
          ),
        ],
      ),
    );
  }
}
