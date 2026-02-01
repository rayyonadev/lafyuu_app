import 'package:books/src/model/product_model.dart';
import 'package:books/src/widget/product_cart_widget.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  /// 🔹 Mock productlar (API o‘rnida)
  final List<ProductModel> allProducts = [
    ProductModel(
      image: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&q=80',
      title: 'Nike Air Max',
      price: '\$120',
    ),
    ProductModel(
      image: 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=800&q=80',
      title: 'Adidas Run',
      price: '\$95',
    ),
    ProductModel(
      image:  'https://images.unsplash.com/photo-1605348532760-6753d2c43329',
      title: 'Puma Shoes',
      price: '\$80',
    ),
    ProductModel(
      image: 'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa',
      title: 'Reebok Classic',
      price: '\$110',
    ),
  ];

  /// 🔹 Searchdan keyingi list
  List<ProductModel> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;
  }

  /// 🔍 SEARCH LOGIC (eng muhim joy)
  void onSearch(String text) {
    setState(() {
      filteredProducts = allProducts
          .where((product) =>
          product.title.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [

          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: onSearch,
              decoration: InputDecoration(
                hintText: 'Search Product',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          /// 📦 PRODUCT LIST
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
              child: Text(
                'Product Not Found',
                style: TextStyle(fontSize: 16),
              ),
            )
                : ListView.builder(
              itemCount: (filteredProducts.length / 2).ceil(),
              itemBuilder: (context, index) {

                final int firstIndex = index * 2;
                final int secondIndex = firstIndex + 1;

                return Row(
                  children: [

                    /// 1-mahsulot
                    ProductCartWidget(
                      coverImage: filteredProducts[firstIndex].image,
                      data: filteredProducts[firstIndex].title,
                      price: filteredProducts[firstIndex].price,
                      delete: false,
                      onTap: true,
                    ),

                    /// 2-mahsulot (agar bo‘lsa)
                    if (secondIndex < filteredProducts.length)
                      ProductCartWidget(
                        coverImage: filteredProducts[secondIndex].image,
                        data: filteredProducts[secondIndex].title,
                        price: filteredProducts[secondIndex].price,
                        delete: false,
                        onTap: true,
                      )
                    else
                      const Spacer(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
