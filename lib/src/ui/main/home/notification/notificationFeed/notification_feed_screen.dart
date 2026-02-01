import 'package:books/src/ui/main/home/notification/notificationItem/notificationitem_screen.dart';
import 'package:flutter/material.dart';

class FeedTab extends StatelessWidget {
  const FeedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        NotificationItem(
          title: "New Product",
          subtitle: "Nike Air Zoom Pegasus 36 Miami",
          time: "June 3, 2015 5:06 PM",
          icon: Icons.notifications,
        ),
        NotificationItem(
          title: "Best Product",
          subtitle: "Nike Air Max 270 React ENG",
          time: "June 3, 2015 5:06 PM",
          icon: Icons.notifications,
        ),
      ],
    );
  }
}
