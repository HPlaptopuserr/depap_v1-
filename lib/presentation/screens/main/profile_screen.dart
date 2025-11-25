import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:depap/services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userEmail = "Loading...";

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
  }

  void _loadUserEmail() async {
    try {
      final email = await AuthService().getCurrentUserEmail();
      if (!mounted) return; // mounted ашиглаж context-г баталгаажуулсан
      setState(() {
        _userEmail = email ?? "No email found";
      });
      log('User email loaded: $_userEmail', name: 'ProfileScreen');
    } catch (e) {
      log('Error loading user email: $e', name: 'ProfileScreen');
    }
  }

  void _signOut() async {
    try {
      await AuthService().signOut();
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      log('Error signing out: $e', name: 'ProfileScreen');
    }
  }

  void _navigateToSettings() {
    try {
      Navigator.pushNamed(context, '/settings');
      log('Navigated to settings', name: 'ProfileScreen');
    } catch (e) {
      log('Error navigating to settings: $e', name: 'ProfileScreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Good Morning!',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
              radius: 20,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _userEmail,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Total balance',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              '\$67,323.78',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.send, 'Send', _signOut),
                _buildActionButton(Icons.download, 'Receive', _loadUserEmail),
                _buildActionButton(Icons.logout, 'Settings', _navigateToSettings),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onPressed) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blue[100],
            child: Icon(icon, color: Colors.blue, size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black),
        ),
      ],
    );
  }
}
