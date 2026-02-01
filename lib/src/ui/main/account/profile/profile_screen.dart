import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/account/profile/edit_profile/edit_profile_screen.dart';
import 'package:books/src/ui/main/account/profile/email/email_screen.dart';
import 'package:books/src/ui/main/account/profile/gender/gender_field.dart';
import 'package:books/src/ui/main/account/profile/password/change_password_screen.dart';
import 'package:books/src/ui/main/account/profile/phone/phone_number_screen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  DateTime? selectedBirthday;
  String? selectedGender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Column(
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditProfileScreen(),
                ),
              );
            },
            child: profileCard(),
          ),
          SizedBox(height: 30,),
          Expanded(
            child: ListView(
              children: [
                profileField(
                  icon: Icons.calendar_today_outlined,
                  title: "Birthday",
                  trailingText: selectedBirthday == null
                      ? ""
                      : "${selectedBirthday!.day}.${selectedBirthday!.month}.${selectedBirthday!.year}",
                  onTap: () => pickBirthday(context),
                ),
                profileField(
                  icon: Icons.person, // yoki Icons.wc
                  title: "Gender",
                  trailingText: selectedGender ?? "Male",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (builder){
                      return GenderField();
                    }));
                  },
                ),
                profileField(
                    icon: Icons.email,
                    title: "Email",
                    trailingText: selectedGender ?? "Derlaxy@yahoo.com",
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (builder){
                        return EmailScreen();
                      }));
                    } ),
                profileField(
                  icon: Icons.smartphone_outlined,
                  title: "Phone Number",
                  trailingText: "(307) 555-0133",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (builder){
                      return PhoneNumberScreen();
                    }));
                  },
                ),

                profileField(
                  icon: Icons.lock_outline,
                  title: "Change Password",
                  trailingText: "••••••••••••••",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (builder){
                      return ChangePasswordFields();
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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor:Colors.blue,
            child: const Icon(Icons.person, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Maximus Gold",
                  style: AppStyle.medium16(AppColors.textColor)),
              const SizedBox(height: 4),
              Text("abc@example.com",
                  style: AppStyle.poppins16(AppColors.grey)),
            ],
          )
        ],
      ),
    );
  }

  Widget profileField({
    required IconData icon,
    required String title,
    String? trailingText, // 👈 arrow oldidagi text
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Colors.blue),
            const SizedBox(width: 16),
            /// Title
            Expanded(
              child: Text(
                title,
                style: AppStyle.poppins16(AppColors.textColor),
              ),
            ),
            /// 👉 ARROW OLDIDAGI TEXT
            if (trailingText != null)
              Text(
                trailingText,
                style: AppStyle.poppins16(AppColors.grey),
              ),

            const SizedBox(width: 8),

            /// Arrow
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> pickBirthday(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedBirthday ?? DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedBirthday = picked;
      });
    }
  }

}
