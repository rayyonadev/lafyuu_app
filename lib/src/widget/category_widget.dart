import 'package:books/src/theme/app_style.dart';
import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  final String text;
  final IconData icon;

  CategoryWidget({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.grey.shade300),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 27, color: Colors.blue),
          ),
          SizedBox(height: 8),
          Text(
            text,
            style: AppStyle.medium12(Colors.grey),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
