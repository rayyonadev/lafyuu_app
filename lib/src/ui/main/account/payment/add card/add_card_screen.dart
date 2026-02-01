import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/payment/febrina%20Card/febrina_card_screen.dart';
import 'package:flutter/material.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final securityController = TextEditingController();
  final cardHolderController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Add Card", style: AppStyle.medium20(AppColors.textColor)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 19, right: 19, bottom: 30),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Controller'lardan ma'lumotlarni olish
              String cardNumber = cardNumberController.text;
              String expiry = expiryController.text;
              String security = securityController.text;
              String cardHolder = cardHolderController.text;

              // Ma'lumotlarni tekshirish (ixtiyoriy)
              // if (cardNumber.isNotEmpty && expiry.isNotEmpty &&
              //     security.isNotEmpty && cardHolder.isNotEmpty) {

                // Yangi screenga o'tish
                Navigator.push(context, MaterialPageRoute(builder: (builder) {
                  return FebrinaCardScreen();
                }));
              // } else {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     const SnackBar(content: Text('Iltimos barcha maydonlarni to\'ldiring')),
              //   );
              // }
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