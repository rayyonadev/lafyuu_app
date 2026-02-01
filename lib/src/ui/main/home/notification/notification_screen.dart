import 'package:flutter/material.dart';

import 'notificationActivity/notification_activity_screen.dart';
import 'notificationFeed/notification_feed_screen.dart';
import 'notificationOffer/notification_offer_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Notification"),
          centerTitle: true,
          bottom: const TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(text: "Offer"),
              Tab(text: "Feed"),
              Tab(text: "Activity"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            OfferTab(),
            FeedTab(),
            ActivityTab(),
          ],
        ),
      ),
    );
  }
}
