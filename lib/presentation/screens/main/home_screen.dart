// import 'package:depap/screens/game/chess_screen.dart';
import 'package:depap/presentation/screens/main/lessons_list.dart';
import 'package:depap/presentation/screens/main/profile_screen.dart';
// import 'package:depap/screens/teachers/teacher_profile_screen.dart';
import 'package:depap/presentation/widgets/game/quiz_game.dart';
import 'package:depap/presentation/widgets/course_card.dart';
import 'package:depap/constants/app_colors.dart';
// import 'package:depap/screens/teachers/teachers_list.dart';
import 'package:flutter/material.dart';
import 'package:depap/presentation/widgets/navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final courses = [
      {
        'title': 'Computer Course',
        'lessons': '15 Lessons',
        'color': Colors.grey,
        'icon': Icons.computer,
      },
      {
        'title': 'English Course',
        'lessons': '12 Lessons',
        'color': Colors.grey,
        'icon': Icons.language,
      },
      {
        'title': 'Design Course',
        'lessons': '8 Lessons',
        'color': Colors.grey,
        'icon': Icons.design_services,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.notifications, color: Colors.black87),
          onPressed: () {},
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
              child: CircleAvatar(
                backgroundImage: const AssetImage('assets/profile.jpg'),
                radius: 20,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Hi, Lalaraa',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your Online Classroom',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.videocam),
                  label: const Text('Record Video Class'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.live_tv),
                  label: const Text('Live Online Class'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.schedule),
                  label: const Text('Schedule'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Сургалтууд',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/lessonslist');
                },
                child: const Text('See more'),
              ),
            ],
          ),

          SizedBox(
            height: 180,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: courses.length,
              separatorBuilder: (context, index) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final course = courses[index];
                return CourseCard(
                  title: course['title'] as String,
                  lessons: course['lessons'] as String,
                  color: course['color'] as Color,
                  icon: course['icon'] as IconData,
                  width: 240,
                  onTap: () {
                    if (course['title'] == 'Computer Course') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LessonsList()),
                      );
                    }
                  },
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Сургалтууд',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/lessonslist');
                },
                child: const Text('See more'),
              ),
            ],
          ),
          SizedBox(
            height: 180,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: courses.length,
              separatorBuilder: (context, index) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final course = courses[index];
                return CourseCard(
                  title: course['title'] as String,
                  lessons: course['lessons'] as String,
                  color: course['color'] as Color,
                  icon: course['icon'] as IconData,
                  width: 150,
                  onTap: () {
                    if (course['title'] == 'Computer Course') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LessonsList()),
                      );
                    }
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Тоглоомын төрөлүүд',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          QuizGame(courses: courses),
        ],
      ),
      bottomNavigationBar: MyNavbar(selectedIndex: 0),
    );
  }
}
