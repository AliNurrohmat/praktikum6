import 'package:flutter/material.dart';
import 'package:praktikum6/Screen/halaman_utama.dart';

void main() {
  runApp(const Wisata());
}

class Wisata extends StatelessWidget {
  const Wisata({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi wisata",
      debugShowCheckedModeBanner: false,
      home: HalamanUtama(),
    );
  }
}
