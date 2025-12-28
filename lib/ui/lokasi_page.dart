import 'package:flutter/material.dart';

class LokasiPage extends StatelessWidget {
  LokasiPage({super.key});

  final List<Map<String, String>> lokasiList = [
    {
      'nama': 'Sungai Citarum',
      'kecamatan': 'Baleendah',
      'status': 'Rawan Tinggi',
    },
    {
      'nama': 'Sungai Cisangkuy',
      'kecamatan': 'Dayeuhkolot',
      'status': 'Rawan Sedang',
    },
    {
      'nama': 'Sungai Cikapundung',
      'kecamatan': 'Bojongsoang',
      'status': 'Rawan Ringan',
    },
    {
      'nama': 'Sungai Ciwidey',
      'kecamatan': 'Ciwidey',
      'status': 'Rawan Sedang',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lokasi Sensor Banjir'),
        backgroundColor: Colors.blueAccent,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: lokasiList.length,
        itemBuilder: (context, index) {
          final lokasi = lokasiList[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on, color: Colors.blue, size: 35),
                  const SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lokasi['nama']!,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text("Kecamatan: ${lokasi['kecamatan']}"),
                      Text("Status Rawan: ${lokasi['status']}"),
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
