import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notif = true;
  bool darkMode = false;
  bool gpsAktif = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Notifikasi"),
            subtitle: const Text("Aktifkan atau matikan notifikasi"),
            value: notif,
            onChanged: (value) {
              setState(() {
                notif = value;
              });
            },
          ),

          SwitchListTile(
            title: const Text("Mode Gelap"),
            subtitle: const Text("Tema aplikasi gelap"),
            value: darkMode,
            onChanged: (value) {
              setState(() {
                darkMode = value;
              });
            },
          ),

          SwitchListTile(
            title: const Text("GPS Aktif"),
            subtitle: const Text("Izinkan aplikasi mengakses lokasi"),
            value: gpsAktif,
            onChanged: (value) {
              setState(() {
                gpsAktif = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
