import 'package:depap/presentation/widgets/navbar.dart';
import 'package:flutter/material.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example list of reels (replace with your data source)
    final List<String> reels = [
      'assets/reel1.mp4',
      'assets/reel2.mp4',
      'assets/reel3.mp4',
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: reels.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              // Placeholder for video player
              Center(
                child: Container(
                  color: Colors.grey[900],
                  child: Icon(
                    Icons.play_circle_fill,
                    color: Colors.white70,
                    size: 100,
                  ),
                ),
              ),
              // Overlay UI (like, comment, share)
              Positioned(
                right: 16,
                bottom: 80,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: Icon(Icons.favorite_border, color: Colors.white),
                      onPressed: () {},
                    ),
                    SizedBox(height: 16),
                    IconButton(
                      icon: Icon(Icons.comment, color: Colors.white),
                      onPressed: () {},
                    ),
                    SizedBox(height: 16),
                    IconButton(
                      icon: Icon(Icons.share, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              // Reel description/user info
              Positioned(
                left: 16,
                bottom: 32,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '@username',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Reel description goes here...',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: MyNavbar(selectedIndex: 1),
    );
  }
}
