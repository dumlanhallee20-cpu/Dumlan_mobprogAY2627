import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: SingleChildScrollView(
        child: Column(
          children: [
            notif.NotificationItem(
              name: 'Sophia Dagoc',
              post: 'liked your photo.',
              description: '2m ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Liam Santos',
              post: 'commented on your post.',
              description: '10m ago · "Clean UI!"',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Chloe Reyes',
              post: 'shared your post.',
              description: '25m ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Noah Cruz',
              post: 'sent a friend request.',
              description: '42m ago · 14 mutuals',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Maya Mendoza',
              post: 'reacted ❤️ to your story.',
              description: '1h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Lucas Garcia',
              post: 'mentioned you in a comment.',
              description: '2h ago · "@Hallee tara"',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Isabella Torres',
              post: 'tagged you in a post.',
              description: '3h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Ethan Bautista',
              post: 'liked your post.',
              description: '4h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Ava Ramos',
              post: 'replied to your comment.',
              description: '5h ago · "Haha same!"',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Gabriel Aquino',
              post: 'invited you to an event.',
              description: '6h ago · Weekend Run',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Mia Navarro',
              post: 'accepted your friend request.',
              description: '8h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Daniel Flores',
              post: 'commented on a post.',
              description: '10h ago · "Got quiz notes?"',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Zoe Castillo',
              post: 'reacted 😆 to your comment.',
              description: '12h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Mateo Rivera',
              post: 'posted in BSIT Devs.',
              description: '14h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Camila Gomez',
              post: 'liked your profile photo.',
              description: '16h ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Julian Morales',
              post: 'shared a memory.',
              description: '1d ago · 1 yr ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Elena Villanueva',
              post: 'commented on your photo.',
              description: '1d ago · "Nice shot!"',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Marco Fernandez',
              post: 'poked you.',
              description: '2d ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Sofia Del Rosario',
              post: 'liked your comment.',
              description: '2d ago',
            ),
            const Divider(),
            notif.NotificationItem(
              name: 'Caleb Mercado',
              post: 'posted an update.',
              description: '3d ago',
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}