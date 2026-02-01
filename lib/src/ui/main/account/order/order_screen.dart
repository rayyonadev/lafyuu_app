import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/order/order_detail/order_detail_screen.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (builder){
                return OrderDetailScreen();
              }));
            },
              child: orderCart()),
          SizedBox(height: 20,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (builder){
                return OrderDetailScreen();
              }));
            },
              child: orderCart())
        ],
      ),
    );
  }
  Widget orderCart(){
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      height: 205,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color:Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("LQNSU346JK",style: AppStyle.medium16(AppColors.textColor),),
            SizedBox(),
            Text("Order at Lafyuu : August 1, 2017",style: AppStyle.poppins16(Colors.grey.shade400),),
             SizedBox(height: 5,),
            Divider(height: 1),
            SizedBox(height: 5),
            Row(
              children: [
                Text("Order Status",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("Shipping",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Items",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("2 Items purchased",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Price",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("\$299,43",style: AppStyle.poppins(Colors.blue),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
