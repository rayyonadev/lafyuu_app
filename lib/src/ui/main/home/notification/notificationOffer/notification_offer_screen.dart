import 'package:books/src/ui/main/home/notification/notificationItem/notificationitem_screen.dart';
import 'package:flutter/material.dart';

class OfferTab extends StatelessWidget {
  const OfferTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        NotificationItem(
          title: "The Best Title",
          subtitle: "Culpa cillum consectetur labore nulla nulla magna irure.",
          time: "April 30, 2014 1:01 PM",
          icon: Icons.local_offer,
        ),
        NotificationItem(
          title: "SUMMER OFFER 98% Cashback",
          subtitle: "Culpa cillum consectetur labore nulla nulla magna irure.",
          time: "April 30, 2014 1:01 PM",
          icon: Icons.local_offer,
        ),
        NotificationItem(
          title: "Special Offer 25% OFF",
          subtitle: "Culpa cillum consectetur labore nulla nulla magna irure.",
          time: "April 30, 2014 1:01 PM",
          icon: Icons.local_offer,
        ),
      ],
    );
  }
}
