
import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/home/notification/notification_screen.dart';
import 'package:books/src/ui/main/search/search_screen.dart';
import 'package:books/src/widget/category_widget.dart';
import 'package:books/src/widget/product_cart_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'favorite/favorite_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (builder){
              return SearchScreen();
            }));
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 5),
            height: 48,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.blue.shade300, size: 20),
                SizedBox(width: 8),
                Text(
                  "Search Product",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder){
                return FavoriteScreen();
              }));
            },
            icon: Icon(Icons.favorite_border_outlined, color: Colors.grey, size: 24),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder){
                return NotificationScreen();
              }));
            },
            icon: Icon(Icons.notifications_none, color: Colors.grey, size: 24),
          ),
        ],
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            bannerSectionWidget(),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Container(
                  height: 8,
                  width: 8,
                  margin: EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: index == 2 ? Colors.blue : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                SizedBox(width: 16),
                Text("Category", style: AppStyle.medium16(AppColors.textColor)),
                Spacer(),
                Text("More Category", style: AppStyle.medium16(Colors.blue)),
                 SizedBox(width: 10,),
              ],
            ),
            SizedBox(height: 10),
            categorySectionWidget(),
            SizedBox(height: 10),
            Row(
              children: [
                SizedBox(width: 16),
                Text("Flash Sale", style: AppStyle.medium16(AppColors.textColor)),
                Spacer(),
                Text("See More", style: AppStyle.medium16(Colors.blue)),
                SizedBox(width: 10,)
              ],
            ),
            SizedBox(height: 15,),
            productCartWidget(),
            SizedBox(height: 15,),
            Row(
              children: [
                SizedBox(width: 16),
                Text("Mega Sale", style: AppStyle.medium16(AppColors.textColor)),
                Spacer(),
                Text("See More", style: AppStyle.medium16(Colors.blue)),
                SizedBox(width: 10,)
              ],
            ),
            SizedBox(height: 15,),
            productCartWidget(),
            SizedBox(height: 10),
            bannerSectionWidget(),
            SizedBox(height:15),
            productCartVerticalWidget()
          ],
        ),
      ),
    );
  }
  Widget bannerSectionWidget(){
    return CarouselSlider.builder(
      itemCount: 3,
      itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex){
        return SizedBox(
          width: double.infinity,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            height: 200,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: CachedNetworkImage(
              imageUrl: "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
              placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
        );
      },options:  CarouselOptions(
      height: 200,
      aspectRatio: 16/8,
      viewportFraction: 0.8,
      initialPage: 0,
      enableInfiniteScroll: true,
      reverse: false,
      autoPlay: true,
      autoPlayInterval: Duration(seconds: 3),
      autoPlayAnimationDuration: Duration(milliseconds: 800),
      autoPlayCurve: Curves.fastOutSlowIn,
      enlargeCenterPage: true,
      enlargeFactor: 0.3,
      scrollDirection: Axis.horizontal,
    ),
    );


  }
  Widget categorySectionWidget(){
    return  SizedBox(
      height: 110,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(width: 16),
          CategoryWidget(text: "Man Shirt", icon: Icons.shopping_bag),
          SizedBox(width: 10),
          SizedBox(width: 10),
          CategoryWidget(text: "Shoes", icon: Icons.shopping_cart),
          SizedBox(width: 10),
          CategoryWidget(text: "Accessories", icon: Icons.watch),
          SizedBox(width: 10),
          CategoryWidget(text: "Women Dress", icon: Icons.checkroom),
          SizedBox(width: 10,),
          CategoryWidget(text: "Men Shirt", icon: Icons.man),
          SizedBox(width: 10),
          CategoryWidget(text: "Pants", icon: Icons.work),
          SizedBox(width: 16),
        ],
      ),
    );
  }
  Widget productCartWidget(){
    return  SizedBox(
      height: 245,
      child: ListView.builder(
          padding: EdgeInsets.only(left: 10,right: 10),
          itemCount: imageUrls.length,
          scrollDirection: Axis.horizontal,
          itemBuilder:(ctx,index){
            return ProductCartWidget(coverImage:imageUrls[index], data: "Nike sport", price: "\$345.24", delete: false, onTap: true,);

          }),

    );
  }
  Widget productCartVerticalWidget(){
    return GridView.builder(
      itemCount: imageUrls.length,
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
          coverImage:imageUrls[index],
          data: "Nike sport",
          price: "\$340.20",
          delete: false, onTap: true,
        );
      },
    );
  }
}
