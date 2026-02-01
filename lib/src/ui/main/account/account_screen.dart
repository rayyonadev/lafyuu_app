import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/address/address_screen.dart';
import 'package:books/src/ui/main/account/order/order_screen.dart';
import 'package:books/src/ui/main/account/payment/payment_screen.dart';
import 'package:books/src/ui/main/account/profile/profile_screen.dart';
import 'package:flutter/material.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Account",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Column(
        children: [
          profileCard(),
          Expanded(
            child: ListView(
              children: [
                accountItem(
                  icon: Icons.person_outline,
                  title: "Profile",
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (builder){
                      return ProfileScreen();
                    }));
                  },
                ),
                accountItem(
                  icon: Icons.shopping_bag_outlined,
                  title: "Orders",
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (builder){
                      return OrderScreen();
                    }));
                  },
                ),
                accountItem(
                  icon: Icons.location_on_outlined,
                  title: "Address",
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (builder){
                      return AddressScreen();
                    }));
                  },
                ),
                accountItem(
                  icon: Icons.credit_card_outlined,
                  title: "Payment",
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (builder){
                      return PaymentScreen();
                    }));
                  },
                ),
              ],
            ),
          ),
        ],
      ),

    );
  }
  Widget profileCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue,
            child: const Icon(Icons.person, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Person",
                  style: AppStyle.medium16(AppColors.textColor)),
              const SizedBox(height: 4),
              Text("View profile",
                  style: AppStyle.poppins16(AppColors.grey)),
            ],
          )
        ],
      ),
    );
  }
  Widget accountItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.blue),
          title: Text(
            title,
            style: AppStyle.poppins16(AppColors.textColor),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
          onTap:onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }


}
