import 'package:flutter/material.dart';
import 'package:smartflood_mobile/ui/home_page.dart';
import 'package:smartflood_mobile/ui/profile_page.dart';
import 'package:smartflood_mobile/ui/settings_page.dart';
import 'package:smartflood_mobile/ui/lokasi_page.dart';
import 'package:smartflood_mobile/ui/laporan_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartFlood',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
     
      initialRoute: '/',
      
      routes: {
        '/': (context) => const HomePage(), 
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
        '/lokasi': (context) => const LokasiPage(),
        '/laporan': (context) => const lapoPage(),
      },
    );
  }
}
