import 'package:flutter/material.dart';
import 'certificate_viewer.dart';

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
