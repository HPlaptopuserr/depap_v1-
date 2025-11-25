import 'package:flutter/material.dart';

class CertificateViewer extends StatelessWidget {
  final String url;

  const CertificateViewer({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Certificate')),
      body: Center(
        child: Text('Гэрчилгээ үзэх: $url'),

      ),
    );
  }
}
