import 'package:depap/presentation/widgets/navbar.dart';
import 'package:flutter/material.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  final List<Map<String, String>> watchlist = [
    {
      'title': 'Flutter Development Course',
      'duration': '12 hours',
      'thumbnail': 'assets/images/flutter_course.jpg',
    },
    {
      'title': 'Python for Beginners',
      'duration': '8 hours',
      'thumbnail': 'assets/images/python_course.jpg',
    },
    {
      'title': 'Web Development Bootcamp',
      'duration': '15 hours',
      'thumbnail': 'assets/images/web_course.jpg',
    },
  ];

  void _removeFromWatchlist(int index) {
    setState(() {
      watchlist.removeAt(index);
    });
  }

  void _onMenuPressed() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Menu товч дарагдлаа!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watchlist'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: _onMenuPressed,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: CircleAvatar(
                backgroundImage: const AssetImage('assets/profile.jpg'),
                radius: 20,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
            watchlist.isEmpty
                ? const Center(
                  child: Text(
                    'Your watchlist is empty!',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
                : ListView.builder(
                  itemCount: watchlist.length,
                  itemBuilder: (context, index) {
                    final item = watchlist[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item['thumbnail']!,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          item['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          item['duration']!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeFromWatchlist(index),
                        ),
                      ),
                    );
                  },
                ),
      ),
      bottomNavigationBar: MyNavbar(selectedIndex: 3),
    );
  }
}
