class CartModel {
  final String image;
  final String title;
  final String price;
  int quantity;

  CartModel({
    required this.image,
    required this.title,
    required this.price,
    this.quantity = 1,
  });
}
