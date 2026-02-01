import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/address/add%20address/add_address_screen.dart';
import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Address",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Column(
        children: [
          detailContainer(),
          detailContainer(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 19,right: 19,bottom: 30,),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(context,MaterialPageRoute(builder: (builder){
                return AddAddressScreen();
              }));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Add Address",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
  Widget detailContainer(){
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
      height: 245,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blue)
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Priscekila",style: AppStyle.medium16(AppColors.textColor),),
            SizedBox(height: 8,),
            Text("3711 Spring Hill Rd undefined Tallahassee",style: AppStyle.poppins16(Colors.grey.shade400),),
            Text("Nevada 52874 United States",style: AppStyle.poppins16(Colors.grey.shade400),),
            SizedBox(height: 14,),
            Text("+99 1234567890",style: AppStyle.poppins16(Colors.grey.shade400),),
            SizedBox(height: 15,),
            Row(
              children: [
                GestureDetector(
                  onTap: (){},
                  child: Container(
                    padding: EdgeInsets.only(left: 23,top: 16),
                    height: 60,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("Edit",style: AppStyle.medium16(AppColors.white),),
                  ),
                ),
                SizedBox(width: 9,),
                IconButton(onPressed: (){}, icon: Icon(Icons.delete_outline,color: AppColors.grey,size: 28,)),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
