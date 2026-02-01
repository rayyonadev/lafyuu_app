import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/widget/custom_filled.dart';
import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  String? selectedGender = "United States";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Address",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: ListView(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Country or region",
                      style:AppStyle.medium16(AppColors.textColor),
                    ),
                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value: selectedGender,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      items: const [
                        DropdownMenuItem(value: "United States", child: Text("United States")),
                        DropdownMenuItem(value: "United Kingdom", child: Text("United Kingdom")),
                        DropdownMenuItem(value: "Afghanistan", child: Text("Afghanistan")),
                        DropdownMenuItem(value: "Albania", child: Text("Albania")),
                        DropdownMenuItem(value: "American Samoa", child: Text("American Samoa")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value;
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
             CustomTextField(label: "First Name"),
              SizedBox(height: 15),
             CustomTextField(label: "Last Name"),
              SizedBox(height: 15),
             CustomTextField(label: "Street Address"),
             SizedBox(height: 15),
            CustomTextField(label: "Street Address 2 (Optional)"),
             SizedBox(height: 15),
             CustomTextField(label: "City"),
              SizedBox(height: 15),
             CustomTextField(label: "State/Province/Region"),
             SizedBox(height: 15),
             CustomTextField(
        label: "Zip Code",
        keyboardType: TextInputType.number,),
              SizedBox(height: 15,),
              Padding(
                padding: const EdgeInsets.only(left: 17),
                child: Text(
                    "Phone Number",
                    style: AppStyle.medium16(AppColors.textColor)
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                    ),
                  ),
                  inputFormatters: [
                    PhoneInputFormatter(
                      defaultCountryCode: 'UZ',
                      allowEndlessPhone: false,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,)
            ]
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
              "Save Address",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
