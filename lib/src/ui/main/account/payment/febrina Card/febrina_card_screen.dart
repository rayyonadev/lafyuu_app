import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/widget/credit_card.dart';
import 'package:flutter/material.dart';

class FebrinaCardScreen extends StatefulWidget {
  const FebrinaCardScreen({super.key});

  @override
  State<FebrinaCardScreen> createState() => _FebrinaCardScreenState();
}

class _FebrinaCardScreenState extends State<FebrinaCardScreen> {
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final securityController = TextEditingController();
  final cardHolderController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lailyfa Febrina Card",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: ListView(
        children: [
          Padding(
            padding:EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                CreditCardWidget(
                  cardNumber: '6326912481249875',
                  cardHolder: 'Lafyuu Febrina',
                  expiryDate: '19/2042',
                  backgroundColor:  Color(0xFF4EC9F5),
                ),
                SizedBox(height: 20,),
                // Card Number
                Text("Card Number", style: AppStyle.medium16(AppColors.textColor)),
                const SizedBox(height: 8),
                TextField(
                  controller: cardNumberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "1231 - 2312 - 3123 - 1231",
                    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Expiration Date va Security Code
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Expiration Date", style: AppStyle.medium16(AppColors.textColor)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: expiryController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "12/12",
                              contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Security Code", style: AppStyle.medium16(AppColors.textColor)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: securityController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "1219",
                              contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Card Holder
                Text("Card Holder", style: AppStyle.medium16(AppColors.textColor)),
                const SizedBox(height: 8),
                TextField(
                    controller: cardHolderController,
                    decoration: InputDecoration(
                      hintText: "Lailyfa Febrina",
                      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                      ),
                    )),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 19,right: 19,bottom: 30,),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {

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
