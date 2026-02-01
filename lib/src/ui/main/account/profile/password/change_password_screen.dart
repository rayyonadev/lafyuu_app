import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:flutter/material.dart';

class ChangePasswordFields extends StatefulWidget {
  const ChangePasswordFields({super.key});

  @override
  State<ChangePasswordFields> createState() => _ChangePasswordFieldsState();
}

class _ChangePasswordFieldsState extends State<ChangePasswordFields> {
  bool oldObscure = true;
  bool newObscure = true;
  bool againObscure = true;

  Widget _passwordField({
    required String title,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        TextField(
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: "••••••••••••",
            prefixIcon: const Icon(
              Icons.lock_outline,
              size: 20,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: onToggle,
            ),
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
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change Password",style: AppStyle.medium20(AppColors.textColor),),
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
              "Save",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
        children: [
        _passwordField(
        title: "Old Password",
          obscure: oldObscure,
          onToggle: () {
            setState(() {
              oldObscure = !oldObscure;
            });
          },
        ),
        const SizedBox(height: 20),

        _passwordField(
          title: "New Password",
          obscure: newObscure,
          onToggle: () {
            setState(() {
              newObscure = !newObscure;
            });
          },
        ),
        const SizedBox(height: 20),

        _passwordField(
          title: "New Password Again",
          obscure: againObscure,
          onToggle: () {
            setState(() {
              againObscure = !againObscure;
            });
          },
        ),
        ],
            ),
      ),
        ],
      ),
    );
  }
}
