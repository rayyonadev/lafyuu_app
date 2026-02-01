import 'package:flutter/material.dart';

class Utils{
  static Widget starInfoSection(start){
    switch(start){
      case 5:
        return Row(
          children: [
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
          ],
        );
      case 4:
        return Row(
          children: [
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
          ],
        );
      case 3:
        return Row(
          children: [
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
          ],
        );
      case 2:
        return Row(
          children: [
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
          ],
        );
      case 1:
        return Row(
          children: [
            Icon(Icons.star,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
            Icon(Icons.star_border_purple500_sharp,color: Colors.orange,),
          ],
        );
      default:
        return SizedBox();
    }

  }
}