import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/payment/add%20card/add_card_screen.dart';
import 'package:books/src/widget/credit_card.dart';
import 'package:flutter/material.dart';

class CreditCardScreen extends StatefulWidget {
  const CreditCardScreen({super.key});

  @override
  State<CreditCardScreen> createState() => _CreditCardScreenState();
}

class _CreditCardScreenState extends State<CreditCardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Credit Card And Debit",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
         child: Column(
           children: [
             CreditCardWidget(
               cardNumber: '6326912481249875',
               cardHolder: 'Lafyuu Febrina',
               expiryDate: '19/2042',
               backgroundColor:  Color(0xFF4EC9F5),
             ),
              SizedBox(height: 20),
             CreditCardWidget(
               cardNumber: '6326912481249875',
               cardHolder: 'Lafyuu Febrina',
               expiryDate: '19/2042',
               backgroundColor:  Color(0xFF6C5CE7),
             ),
              SizedBox(height: 40),
           ],
         ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 19,right: 19,bottom: 30,),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder){
                return AddCardScreen();
              }));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Add Card",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
