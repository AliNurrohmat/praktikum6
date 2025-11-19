import 'package:flutter/material.dart';
import 'package:praktikum6/Model/Wisata.dart';

Widget TampilGrid() {
  Wisata alat = Wisata();

  return GridView.builder(
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
    itemBuilder: (context, index) {
      var data = alat.data[index];
      return Card(
        child: Column(
          children: [
            Expanded(child: Image.asset(data['gambar'], fit: BoxFit.cover)),
            Text(data['namatempat']),
          ],
        ),
      );
    },
  );
}
