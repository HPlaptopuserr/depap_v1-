import 'package:flutter/material.dart';
import 'package:depap/presentation/screens/main/certificate_viewer.dart';

final List<Map<String, String>> certifications = [
  {
    'title': 'Flutter Basics',
    'date': '2025-06-01',
    'certificateUrl':
        'https://m.media-amazon.com/images/I/71bpEJf8IEL._AC_SL1424_.jpg',
  },
  {
    'title': 'Advanced Dart',
    'date': '2025-06-10',
    'certificateUrl': 'https://example.com/cert2',
  },
];

class CertificationScreen extends StatelessWidget {
  const CertificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Certifications')),
      body: ListView.builder(
        itemCount: certifications.length,
        itemBuilder: (context, index) {
          final cert = certifications[index];
          return CertificationItem(
            title: cert['title']!,
            date: cert['date']!,
            certificateUrl: cert['certificateUrl']!,
          );
        },
      ),
    );
  }
}

class CertificationItem extends StatelessWidget {
  final String title;
  final String date;
  final String certificateUrl;

  const CertificationItem({
    super.key,
    required this.title,
    required this.date,
    required this.certificateUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Text(date),
        trailing: IconButton(
          icon: const Icon(Icons.open_in_new),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CertificateViewer(url: certificateUrl),
              ),
            );
          },
        ),
      ),
    );
  }
}
