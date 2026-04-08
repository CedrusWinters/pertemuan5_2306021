import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  //inisialisasi data produk
  final String name;
  final String imageUrl;
  final int price;

  HomePage({
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halaman home'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Image.network(
            imageUrl,
            width: 200,
            height: 300,
            fit: BoxFit.cover,
          ),
          Text(
            name,
            style: TextStyle(fontWeight: .bold, fontSize: 16),
          ),
          Text(
            price.toString(),
            style: TextStyle(
              color: Colors.green,
              fontWeight: .bold,
              fontSize: 20,
            ),
          ),
          ElevatedButton(
            child: Text("Lihat detail"),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}
