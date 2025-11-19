import 'package:flutter/material.dart';
import 'package:praktikum6/Widget/Grid.dart';
import 'package:praktikum6/Widget/List.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Halaman List-List an",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: "Menu List"),
              Tab(icon: Icon(Icons.grid_on), text: "Menu Grid"),
            ],
          ),
        ),
        body: TabBarView(children: [TampilList(), TampilGrid()]),
      ),
    );
  }
}
