import 'package:flutter/material.dart';

class DetailHalaman extends StatelessWidget {
  final String namatempat;
  final String gambar;
  final String deskripsi;
  const DetailHalaman({
    super.key,
    required this.namatempat,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(namatempat), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(gambar, width: double.infinity, fit: BoxFit.cover),
            SizedBox(height: 20),

            Center(
              child: Text(
                namatempat,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                deskripsi,
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
