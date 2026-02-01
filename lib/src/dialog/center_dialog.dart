import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../theme/app_colors.dart';
import '../theme/app_style.dart';

class CenterDialog{

  static showErrorDialog(BuildContext context,String title){
    showDialog(context: context, builder: (builder){
      return AlertDialog(
        title: Text("XATOLIK!",style: AppStyle.medium16(AppColors.red),),
        content: Text(title,style: AppStyle.semiBold16(AppColors.black),),
      );
    });
  }
  static showLoadingDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return const Center(
          child: SpinKitFadingCircle(
            color: Colors.blue,
            size: 50.0,
          ),
        );
      },
    );
  }
}