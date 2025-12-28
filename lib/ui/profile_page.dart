import 'package:flutter/material.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Pengguna"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/profile_placeholder.png"),
            ),

            const SizedBox(height: 20),

            
            const Text(
              "Salwa Azkia Mulyana",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

           
            const Text(
              "salwaazkiamulyana@student.telkomuniversity.ac.id",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 5),

            
            const Text(
              "NIM: 707012400029",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 40),

           
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text("Pengaturan"),
            )
          ],
        ),
      ),
    );
  }
}
