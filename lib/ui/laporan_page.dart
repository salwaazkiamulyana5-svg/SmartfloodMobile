import 'package:flutter/material.dart';

class LaporanPage extends StatelessWidget {
  LaporanPage({super.key});

  final List<Map<String, String>> laporanList = [
    {
      'lokasi': 'Sungai Citarum',
      'ketinggian': '120 cm',
      'status': 'Siaga 1',
      'waktu': '12-11-2025 08:30',
    },
    {
      'lokasi': 'Sungai Cisangkuy',
      'ketinggian': '150 cm',
      'status': 'Siaga 1',
      'waktu': '13-11-2025 07:50',
    },
    {
      'lokasi': 'Sungai Cikapundung',
      'ketinggian': '85 cm',
      'status': 'Siaga 3',
      'waktu': '10-12-2025 07:20',
    },
    {
      'lokasi': 'Sungai Ciwidey',
      'ketinggian': '95 cm',
      'status': 'Siaga 3',
      'waktu': '11-12-2025 06:45',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Banjir'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: laporanList.length,
        itemBuilder: (context, index) {
          final laporan = laporanList[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    laporan['lokasi'] ?? '',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.water_drop, color: Colors.blue),
                      const SizedBox(width: 8),
                      Text("Ketinggian Air: ${laporan['ketinggian']}"),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.warning, color: Colors.orange),
                      const SizedBox(width: 8),
                      Text("Status: ${laporan['status']}"),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text("Waktu: ${laporan['waktu']}"),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
