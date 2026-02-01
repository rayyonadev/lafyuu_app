import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int quantity = 1; // Mock quantity

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Your Cart",style:AppStyle.medium20(AppColors.textColor),),
      ),
      body: ListView(
        children: [
          cartItem(),
          cartItem(),
          SizedBox(height: 25,),
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(left: 20),
                height: 60,
                width:270,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(13),bottomLeft: Radius.circular(13)),
                  border: Border.all(color: Colors.grey.shade300)
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 10,top: 15),
                  child: Text("Enter Cupon Code",style: AppStyle.medium16(AppColors.grey),),
                ),
              ),
              Container(
                height: 60,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(13),bottomRight: Radius.circular(13)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20,top: 15),
                  child: Text("Apply",style: AppStyle.medium16(AppColors.white),),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            height: 170,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200)
            ),
            child: Column(
              children: [
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(width: 15,),
                    Text("Items (3)",style: AppStyle.poppins(Colors.grey),),
                    Spacer(),
                    Text("\$598.86",style: AppStyle.poppins(AppColors.black),),
                    SizedBox(width: 15,)
                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(width: 15,),
                    Text("Shipping",style: AppStyle.poppins(Colors.grey),),
                    Spacer(),
                    Text("\$40.00",style: AppStyle.poppins(AppColors.black),),
                    SizedBox(width: 15,)
                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(width: 15,),
                    Text("Import charges",style: AppStyle.poppins(Colors.grey),),
                    Spacer(),
                    Text("\$128.00",style: AppStyle.poppins(AppColors.black),),
                    SizedBox(width: 15,)
                  ],
                ),
                SizedBox(height: 19,),
                Row(
                  children: [
                    SizedBox(width: 15,),
                    Text("Total Price",style: AppStyle.poppins(Colors.black),),
                    Spacer(),
                    Text("\$766.86",style: AppStyle.poppins(Colors.blue),),
                    SizedBox(width: 15,)
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            "Check Out",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget cartItem() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
                width: 90,
                height: 90,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nike Air Zoom Pegasus 36 Miami',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '\$299.43',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        quantityBtn(Icons.remove),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(quantity.toString()),
                        ),
                        quantityBtn(Icons.add),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.delete_outline, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
  Widget quantityBtn(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 16),
    );
  }
}
