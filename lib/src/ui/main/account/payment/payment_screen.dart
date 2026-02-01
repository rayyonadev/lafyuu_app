import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/payment/credit%20card/credit_card_screen.dart';
import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment",style:AppStyle.medium20(AppColors.textColor) ,),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,),
        child: Column(
          children: [
            SizedBox(height: 17,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (builder){
                  return CreditCardScreen();
                }));
              },
              child: Row(
                children: [
                  Icon(Icons.credit_card, color: Colors.blue, size: 25),
                  SizedBox(width: 12),
                  Text("Credit Card Or Debit",style: AppStyle.medium16(AppColors.textColor),),
                ],
              ),
            ),
            SizedBox(height: 15,),
            GestureDetector(
              onTap: (){},
              child: Row(
                children: [
                  Icon(Icons.paypal, color: Colors.blue, size: 25),
                  SizedBox(width: 12),
                  Text("Paypal",style: AppStyle.medium16(AppColors.textColor),),
                ],
              ),
            ),
            SizedBox(height: 15,),
            GestureDetector(
              child: Row(
                children: [
                  Icon(Icons.account_balance, color: Colors.blue, size: 25),
                  SizedBox(width: 12),
                  Text("Bank Transfer",style: AppStyle.medium16(AppColors.textColor),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
