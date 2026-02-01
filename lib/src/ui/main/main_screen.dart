import 'package:books/src/ui/main/account/account_screen.dart';
import 'package:books/src/ui/main/cart/cart_screen.dart';
import 'package:books/src/ui/main/offer/offer_screen.dart';
import 'package:books/src/ui/main/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'home/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    OfferScreen(),
    AccountScreen()
  ];
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            child: GNav(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              gap: 8,
              activeColor: Colors.white,
              color: Colors.black,
              iconSize: 22,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),

              tabBackgroundColor: Colors.blue,

              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },

              tabs: const [
                GButton(
                  icon: Icons.home,
                  text: 'Home',
                ),
                GButton(
                  icon: Icons.search,
                  text: 'Explorer',
                ),
                GButton(
                  icon: Icons.shopping_cart,
                  text: 'Cart',
                ),
                GButton(
                  icon: Icons.local_offer,
                  text: 'Offer',
                ),
                GButton(
                  icon: Icons.person,
                  text: 'Account',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
