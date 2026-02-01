import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/detail/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductCartWidget extends StatelessWidget{
  final String coverImage;
  final String data;
  final String price;
  final bool delete;
  final VoidCallback? onDelete;
  final String? rating;
  final bool onTap;
  ProductCartWidget({super.key, required this.coverImage, required this.data, required this.price, required this.delete, this.onDelete, this.rating, required this.onTap});
  @override
  Widget build(BuildContext context) {
   return Expanded(
     child: GestureDetector(
       onTap: (){
         if(onTap == true) {
           Navigator.push(context, MaterialPageRoute(builder: (builder){
             return ProductDetailScreen();
           }));
         }
       },
       child: Container(
         margin: EdgeInsets.symmetric(horizontal: 5,vertical: 5),
         width: 140,
         height: 240,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(5),
           border: Border.all(color: Colors.grey.shade300),
         ),
         child:Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Container(
               margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
               child: ClipRRect(
                 borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                 child: CachedNetworkImage(
                   imageUrl: coverImage,
                   height: 120,
                   width: double.infinity,
                   fit: BoxFit.cover,
                   errorWidget: (context, url, error) => Icon(Icons.error),
                 ),
               ),
             ),

             SizedBox(height: 3),

             Padding(
               padding: const EdgeInsets.only(left: 15),
               child: Text(data, maxLines: 2, overflow: TextOverflow.ellipsis),
             ),

             SizedBox(height: 5),
             Padding(
               padding: const EdgeInsets.only(left: 15),
               child: Text(price, style: TextStyle(color: Colors.blue)),
             ),

             SizedBox(height: 5),
             Padding(
               padding: const EdgeInsets.only(left: 15),
               child: Row(
                 children: [
                   Text("\$534,33",
                       style:TextStyle(fontSize: 9,color: Colors.grey,
                       overflow: TextOverflow.ellipsis)),
                   SizedBox(width: 6),
                   Text("24% Off",
                       style:TextStyle(fontSize: 9,color: Colors.redAccent,
                           overflow: TextOverflow.ellipsis)),
                 ],
               ),
             ),
             SizedBox(height: 3),
             if (delete)
               Align(
                 alignment: Alignment.centerRight,
                 child: IconButton(
                   icon: const Icon(Icons.delete, color: Colors.grey),
                   onPressed: onDelete, // 👈 MUHIM
                 ),
               ),
           ],
         ),
       ),
     ),
   );
  }
}