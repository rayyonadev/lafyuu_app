import 'package:books/src/widget/product_cart_widget.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Map<String, String>> favorites = [
    {
      "image": "https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa",
      "title": "Nike Air Max 270 React ENG",
      "price": "\$299.43",
    },
    {
      "image": "https://images.unsplash.com/photo-1605348532760-6753d2c43329",
      "title": "Nike Air Max 270 React ENG",
      "price": "\$299.43",
    },
    {
      "image": "https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=800&q=80",
      "title": "Nike Air Max 270 React ENG",
      "price": "\$299.43",
    },
    {
      "image": "https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&q=80",
      "title": "Nike Air Max 270 React ENG",
      "price": "\$299.43",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Product"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: favorites.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.58,
          ),
          itemBuilder: (context, index) {
            final item = favorites[index];
            return ProductCartWidget(
              coverImage: item["image"]!,
              data: item["title"]!,
              price: item["price"]!,
              delete: true,

              onDelete: () {
                setState(() {
                  favorites.removeAt(index);
                });
              }, onTap: true,
            );
          },
        ),
      ),
    );
  }
}
