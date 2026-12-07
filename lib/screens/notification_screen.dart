import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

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
          children: const [
            CustomInformation(
              name: 'Sophia Dagoc',
              post: 'liked your photo.',
              description: '2m ago',
              imageUrl: 'assets/images/dog.png',
            ),
            Divider(),
            CustomInformation(
              name: 'Mark Reyes',
              post: 'commented on your post.',
              description: '10m ago · "Clean UI!"',
              imageUrl: 'https://picsum.photos/id/1005/200/200',
            ),
            Divider(),
            CustomInformation(
              name: 'Jm Villanueva',
              post: 'shared your post.',
              description: '25m ago',
              imageUrl: 'https://i.pravatar.cc/200?img=12',
            ),
            Divider(),
            CustomInformation(
              name: 'Noah Arc',
              post: 'sent a friend request.',
              description: '42m ago · 14 mutuals',
              imageUrl: 'assets/images/jm.png',
            ),
            Divider(),
            CustomInformation(
              name: 'Maya Bird',
              post: 'reacted ❤️ to your story.',
              description: '1h ago',
              imageUrl: 'https://picsum.photos/id/1011/200/200',
            ),
            Divider(),
            CustomInformation(
              name: 'John the Baptist',
              post: 'mentioned you in a comment.',
              description: '2h ago · "@Hallee tara"',
              imageUrl: 'assets/images/oo.png',
            ),
            Divider(),
            CustomInformation(
              name: 'Isaiah Cruz',
              post: 'tagged you in a post.',
              description: '3h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=15',
            ),
            Divider(),
            CustomInformation(
              name: 'Ethan Leigh',
              post: 'liked your post.',
              description: '4h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=33',
            ),
            Divider(),
            CustomInformation(
              name: 'Ava Maria',
              post: 'replied to your comment.',
              description: '5h ago · "Haha same!"',
              imageUrl: 'https://i.pravatar.cc/200?img=47',
            ),
            Divider(),
            CustomInformation(
              name: 'Gab',
              post: 'invited you to an event.',
              description: '6h ago · Weekend Run',
              imageUrl: 'https://i.pravatar.cc/200?img=52',
            ),
            Divider(),
            CustomInformation(
              name: 'Vhong Navarro',
              post: 'accepted your friend request.',
              description: '8h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=60',
            ),
            Divider(),
            CustomInformation(
              name: 'Daniel Padila',
              post: 'commented on a post.',
              description: '10h ago · "Got quiz notes?"',
              imageUrl: 'https://i.pravatar.cc/200?img=68',
            ),
            Divider(),
            CustomInformation(
              name: 'Husie Dumlan',
              post: 'reacted 😆 to your comment.',
              description: '12h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=8',
            ),
            Divider(),
            CustomInformation(
              name: 'Mateo Gutierrez',
              post: 'posted in BSIT Devs.',
              description: '14h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=14',
            ),
            Divider(),
            CustomInformation(
              name: 'Camila Gomez',
              post: 'liked your profile photo.',
              description: '16h ago',
              imageUrl: 'https://i.pravatar.cc/200?img=44',
            ),
            Divider(),
            CustomInformation(
              name: 'Juline Santos',
              post: 'shared a memory.',
              description: '1d ago · 1 yr ago',
              imageUrl: 'https://i.pravatar.cc/200?img=45',
            ),
            Divider(),
            CustomInformation(
              name: 'Maria Elena',
              post: 'commented on your photo.',
              description: '1d ago · "Nice shot!"',
              imageUrl: 'https://i.pravatar.cc/200?img=32',
            ),
            Divider(),
            CustomInformation(
              name: 'Marco Fernandez',
              post: 'poked you.',
              description: '2d ago',
              imageUrl: 'https://i.pravatar.cc/200?img=53',
            ),
            Divider(),
            CustomInformation(
              name: 'Sofia The Second',
              post: 'liked your comment.',
              description: '2d ago',
              imageUrl: 'https://i.pravatar.cc/200?img=49',
            ),
            Divider(),
            CustomInformation(
              name: 'Caleb',
              post: 'posted an update.',
              description: '3d ago',
              imageUrl: 'https://i.pravatar.cc/200?img=11',
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}