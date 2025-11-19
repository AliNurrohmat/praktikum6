import 'package:flutter/material.dart';
import 'package:praktikum6/Model/Wisata.dart';
import 'package:praktikum6/Screen/detail_halaman.dart';

Widget TampilList() {
  Wisata alat = Wisata();

  return ListView.builder(
    itemCount: alat.data.length,
    itemBuilder: (context, index) {
      var data = alat.data[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
        child: ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailHalaman(
                  namatempat: data['namatempat']!,
                  gambar: data['gambar']!,
                  deskripsi: data['deskripsi']!,
                ),
              ),
            );
          },
          leading: Image.asset(
            data['gambar'] ?? "",
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(data['namatempat']),
        ),
      );
    },
  );
}
