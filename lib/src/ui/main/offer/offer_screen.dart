import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:books/src/ui/main/offer/offer_detail/offer_detail_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Offer",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body: Column(
        children: [
          SizedBox(height: 25,),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            height: 90,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(5)
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 9,),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text("Use “MEGSL” Cupon For ",style: AppStyle.medium20(AppColors.white),),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text("Get 90%off",style: AppStyle.medium20(AppColors.white),),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (builder){
                return OfferDetailScreen();
              }));
            },
           child: bannerSectionWidget()),
          SizedBox(height: 15,),
          GestureDetector(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (builder){
                  return OfferDetailScreen();
                }));
              },
              child: bannerSectionWidget()),
        ],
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
}
