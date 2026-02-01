import 'package:books/src/ui/main/home/notification/notificationItem/notificationitem_screen.dart';
import 'package:flutter/material.dart';

class ActivityTab extends StatelessWidget {
  const ActivityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        NotificationItem(
          title: "Transaction Nike Air Zoom Product",
          subtitle: "Culpa cillum consectetur labore nulla.",
          time: "April 30, 2014 1:01 PM",
          icon: Icons.shopping_bag,
        ),
        NotificationItem(
          title: "Transaction Nike Air Max",
          subtitle: "Culpa cillum consectetur labore nulla.",
          time: "April 30, 2014 1:01 PM",
          icon: Icons.shopping_bag,
        ),
      ],
    );
  }
}
