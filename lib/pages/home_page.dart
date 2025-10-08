import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/item_card.dart';

class Item {
  final String name;
  final int price;
  final String image;
  final int stock;
  final double rating;

  const Item({
    required this.name,
    required this.price,
    required this.image,
    required this.stock,
    required this.rating,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Item> items = const [
    Item(
      name: 'BOXY TEE NERITIC',
      price: 170000,
      image: 'images/4.jpg',
      stock: 10,
      rating: 4.9,
    ),
    Item(
      name: 'BOXY TEE 8BEARK',
      price: 170000,
      image: 'images/1.jpg',
      stock: 8,
      rating: 4.9,
    ),
    Item(
      name: 'BOXY TEE LA REVELATION BLACK',
      price: 170000,
      image: 'images/2.jpg',
      stock: 20,
      rating: 4.9,
    ),
    Item(
      name: 'BOXY TEE LA REVELATION WHITE',
      price: 170000,
      image: 'images/3.jpg',
      stock: 5,
      rating: 4.9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Reycelty Store',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 4,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ItemCard(item: item);
                },
              ),
            ),
          ),
          Container(
            color: Colors.black,
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            child: const Text(
              'Randa Heru Kusuma - 2341760009',
              style: TextStyle(color: Colors.white, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
