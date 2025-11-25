import 'package:depap/presentation/widgets/superwidgets/video_player.dart';
import 'package:flutter/material.dart';

class LessonsList extends StatefulWidget {
  const LessonsList({super.key});

  @override
  State<LessonsList> createState() => _LessonsListState();
}

class _LessonsListState extends State<LessonsList> {
  final List<String> comments = [];
  final TextEditingController commentController = TextEditingController();
  int selectedLesson = 0;
  int selectedTab = 0;
  
  @override
  Widget build(BuildContext context) {
    final lessons = [
      {
        'title': 'Introduction Video',
        'duration': '2:00 min',
        'video': 'assets/videos/video.mp4',
      },
      {
        'title': 'Start your english program',
        'duration': '13:00 min',
        'video': 'assets/videos/video.mp4',
      },
      {
        'title': 'How to do english lessons learn',
        'duration': '18:00 min',
        'video': 'assets/videos/video.mp4',
      },
      {
        'title': 'Important rules to english speak',
        'duration': '14:00 min',
        'video': 'assets/videos/video.mp4',
      },
      {
        'title': 'Learn 6 very important lessons',
        'duration': '12:00 min',
        'video': 'assets/videos/video.mp4',
      },
      {
        'title': 'The secret native speaker learn',
        'duration': '9:00 min',
        'video': 'assets/videos/video.mp4',
      },
    ];

    return Scaffold(
      
      backgroundColor: const Color(0xFFEAF6FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Introduction Video',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.all(12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 180,
                  child: LocalVideoScreen(
                    videoPath: lessons[selectedLesson]['video']!,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4),
            child: Text(
              lessons[selectedLesson]['title']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              '1.1K Students View',
              style: TextStyle(color: Colors.grey[700], fontSize: 13),
            ),
          ),
          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          selectedTab == 0 ? Colors.grey : Colors.white,
                      foregroundColor:
                          selectedTab == 0 ? Colors.white : Colors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedTab = 0;
                      });
                    },
                    child: const Text('Lessons'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          selectedTab == 1 ? Colors.grey : Colors.white,
                      foregroundColor:
                          selectedTab == 1 ? Colors.white : Colors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedTab = 1;
                      });
                    },
                    child: const Text('Comment'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child:
                selectedTab == 0
                    ? ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: lessons.length,
                      itemBuilder: (context, index) {
                        final lesson = lessons[index];
                        final isSelected = index == selectedLesson;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedLesson = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.grey : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: Text(
                                '${index + 1}.',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isSelected ? Colors.black : Colors.grey,
                                ),
                              ),
                              title: Text(
                                lesson['title']!,
                                style: TextStyle(
                                  fontWeight:
                                      isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                  color:
                                      isSelected
                                          ? Colors.black
                                          : Colors.black87,
                                ),
                              ),
                              subtitle: Text(
                                lesson['duration']!,
                                style: TextStyle(
                                  color:
                                      isSelected
                                          ? Colors.black87
                                          : Colors.grey[700],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    )
                    : Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: comments.length,
                            itemBuilder:
                                (context, index) =>
                                    ListTile(title: Text(comments[index])),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: commentController,
                                  decoration: const InputDecoration(
                                    hintText: 'Сэтгэгдэл бичих...',
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.send),
                                onPressed: () {
                                  if (commentController.text
                                      .trim()
                                      .isNotEmpty) {
                                    setState(() {
                                      comments.add(
                                        commentController.text.trim(),
                                      );
                                      commentController.clear();
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
          ),
        ],
      ),
    );
  }
}
