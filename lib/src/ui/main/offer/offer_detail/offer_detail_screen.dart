import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/search/search_screen.dart';
import 'package:books/src/widget/product_cart_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class OfferDetailScreen extends StatefulWidget {
  const OfferDetailScreen({super.key});

  @override
  State<OfferDetailScreen> createState() => _OfferDetailScreenState();
}

class _OfferDetailScreenState extends State<OfferDetailScreen> {
  final List<String> imageUrls = [
    'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa',
    'https://images.unsplash.com/photo-1605348532760-6753d2c43329',
    'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=800&q=80',
    'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&q=80',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Super Flash Sale",style: AppStyle.medium20(AppColors.textColor),),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (builder){
              return SearchScreen();
            }));
          }, icon: Icon(Icons.search)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 25,),
            bannerSectionWidget(),
            SizedBox(height: 15,),
            productCartVerticalWidget()
          ],
        ),
      ),
    );
  }
  Widget bannerSectionWidget(){
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        height: 200,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: CachedNetworkImage(
          imageUrl: "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
          placeholder: (context, url) => Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }
  Widget productCartVerticalWidget(){
    return GridView.builder(
      itemCount: 4,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.75
      ),
      itemBuilder: (context, index) {
        return ProductCartWidget(
          coverImage: imageUrls[index],
          data: "Nike Air Max",
          price: "\$123.24",
          delete: false, onTap: true,
        );
      },
    );
  }
}
