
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
            // Connected to: Just finished my morning run!
            CustomInformation(
              name: 'Sophia Dagoc',
              post: 'liked your photo.',
              description: '2m ago',
              imageUrl: 'assets/images/dog.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'Just finished my morning run!',
              targetDate: 'October 12',
              targetNumOfLikes: 150,
              targetPostImageUrl: 'assets/images/dagoc.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            // Connected to: Just woke up!
            CustomInformation(
              name: 'Mark Reyes',
              post: 'commented on your post.',
              description: '10m ago · "Clean UI!"',
              imageUrl: 'assets/images/pewdipie.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'Just woke up!',
              targetDate: 'October 20',
              targetNumOfLikes: 120,
              targetPostImageUrl: 'assets/images/jwu.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            // Connected to: wohoo!
            CustomInformation(
              name: 'Jm Villanueva',
              post: 'shared your post.',
              description: '25m ago',
              imageUrl: 'assets/images/ron.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'wohoo!',
              targetDate: 'October 9',
              targetNumOfLikes: 10,
              targetPostImageUrl: 'assets/images/chick.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Noah Arc',
              post: 'sent a friend request.',
              description: '42m ago · 14 mutuals',
              imageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            // Connected to: miss u guys!
            CustomInformation(
              name: 'Maya Bird',
              post: 'reacted ❤️ to your story.',
              description: '1h ago',
              imageUrl: 'assets/images/sagwan.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'miss u guys!',
              targetDate: 'October 1',
              targetNumOfLikes: 90,
              targetPostImageUrl: 'assets/images/play.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            // Connected to: Joel's tulugtulugan para --
            CustomInformation(
              name: 'John the Baptist',
              post: 'mentioned you in a comment.',
              description: '2h ago · "@Hallee tara"',
              imageUrl: 'assets/images/oo.png',
              targetUserName: 'Joel Embidd',
              targetPostContent: 'tulugtulugan para --',
              targetDate: 'October 11',
              targetNumOfLikes: 100,
              targetProfileImageUrl: 'assets/images/oo.png',
            ),
            Divider(),

            // Connected to: Joel's bweysit --
            CustomInformation(
              name: 'Isaiah Cruz',
              post: 'tagged you in a post.',
              description: '3h ago',
              imageUrl: 'assets/images/dila.png',
              targetUserName: 'Joel Embidd',
              targetPostContent: 'bweysit --',
              targetDate: 'November 11',
              targetNumOfLikes: 16,
              targetProfileImageUrl: 'assets/images/oo.png',
            ),
            Divider(),

            // Connected to: Joel's bonak talaga ni dwayne wade --
            CustomInformation(
              name: 'Ethan Leigh',
              post: 'liked your post.',
              description: '4h ago',
              imageUrl: 'assets/images/pgo.png',
              targetUserName: 'Joel Embidd',
              targetPostContent: 'bonak talaga ni dwayne wade --',
              targetDate: 'October 18',
              targetNumOfLikes: 1000,
              targetProfileImageUrl: 'assets/images/oo.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Ava Maria',
              post: 'replied to your comment.',
              description: '5h ago · "Haha same!"',
              imageUrl: 'assets/images/popo.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'Just finished my morning run!',
              targetDate: 'October 12',
              targetNumOfLikes: 150,
              targetPostImageUrl: 'assets/images/dagoc.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

             CustomInformation(
              name: 'Hallee Dumlan',
              post: 'replied to your comment.',
              description: '5h ago · "Haha same!"',
              imageUrl: 'assets/images/popo.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'Just finished my morning run!',
              targetDate: 'October 12',
              targetNumOfLikes: 150,
              targetPostImageUrl: 'assets/images/dagoc.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Gab',
              post: 'invited you to an event.',
              description: '6h ago · Weekend Run',
              imageUrl: 'assets/images/coco.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Vhong Navarro',
              post: 'accepted your friend request.',
              description: '8h ago',
              imageUrl: 'assets/images/alaman.png',
            ),
            Divider(),

            // Connected to: Joel's sakit na ng ulo ko sayo luka donchich --
            CustomInformation(
              name: 'Daniel Padila',
              post: 'commented on a post.',
              description: '10h ago · "Got quiz notes?"',
              imageUrl: 'assets/images/ashton.png',
              targetUserName: 'Joel Embidd',
              targetPostContent: 'sakit na ng ulo ko sayo luka donchich --',
              targetDate: 'November 12',
              targetNumOfLikes: 12,
              targetProfileImageUrl: 'assets/images/oo.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Husie Dumlan',
              post: 'reacted 😆 to your comment.',
              description: '12h ago',
              imageUrl: 'assets/images/brown.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Mateo Gutierrez',
              post: 'posted in BSIT Devs.',
              description: '14h ago',
              imageUrl: 'assets/images/bubu.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Camila Gomez',
              post: 'liked your profile photo.',
              description: '16h ago',
              imageUrl: 'assets/images/girl.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Juline Santos',
              post: 'shared a memory.',
              description: '1d ago · 1 yr ago',
              imageUrl: 'assets/images/hey.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Maria Elena',
              post: 'commented on your photo.',
              description: '1d ago · "Nice shot!"',
              imageUrl: 'assets/images/kulot.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'hanuto!',
              targetDate: 'October 8',
              targetNumOfLikes: 1,
              targetPostImageUrl: 'assets/images/shoe.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Marco Fernandez',
              post: 'poked you.',
              description: '2d ago',
              imageUrl: 'assets/images/pppp.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Sofia The Second',
              post: 'liked your comment.',
              description: '2d ago',
              imageUrl: 'assets/images/qqq.png',
              targetUserName: 'Joel Embidd',
              targetPostContent: 'init sa north korea --',
              targetDate: 'December 11',
              targetNumOfLikes: 101,
              targetPostImageUrl: '',
              targetProfileImageUrl: 'assets/images/oo.png',
            ),
            Divider(),

            CustomInformation(
              name: 'Caleb',
              post: 'posted an update.',
              description: '3d ago',
              imageUrl: 'assets/images/pppp.png',
              targetUserName: 'Hallee Dumlan',
              targetPostContent: 'Just finished my morning run!',
              targetDate: 'October 12',
              targetNumOfLikes: 150,
              targetPostImageUrl: 'assets/images/dagoc.png',
              targetProfileImageUrl: 'assets/images/jm.png',
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}
