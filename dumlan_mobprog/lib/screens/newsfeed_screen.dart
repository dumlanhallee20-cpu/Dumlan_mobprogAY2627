import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userAvatar: 'assets/images/oo.png',
          userName: 'Joel Embidd',
          postContent: 'tulugtulugan para --',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: false,
        ),
        NewsFeedCard(
          userAvatar: 'assets/images/jm.png',
          userName: 'Hallee Dumlan',
          postContent: 'Just finished my morning run!',
          numOfLikes: 150,
          date: 'October 12',
          hasImage: true,
          imagePath: 'assets/images/dagoc.jpg', // Change to your post image asset path
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/oo.png',
          userName: 'Joel Embidd',
          postContent: 'bweysit --',
          numOfLikes: 16,
          date: 'NOvember 11',
          hasImage: false,
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/oo.png',
          userName: 'Joel Embidd',
          postContent: 'bonak talaga ni dwayne wade --',
          numOfLikes: 1000,
          date: 'October 18',
          hasImage: false,
        ),
        NewsFeedCard(
          userAvatar: 'assets/images/oo.png',
          userName: 'Joel Embidd',
          postContent: 'sakit na ng ulo ko sayo luka donchich --',
          numOfLikes: 12,
          date: 'november 12',
          hasImage: false,
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/jm.png',
          userName: 'Hallee Dumlan',
          postContent: 'Just woke up!',
          numOfLikes: 120,
          date: 'October 20',
          hasImage: true,
          imagePath: 'assets/images/jwu.png', // Change to your post image asset path
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/jm.png',
          userName: 'Hallee Dumlan',
          postContent: 'wohoo!',
          numOfLikes: 10,
          date: 'October 9',
          hasImage: true,
          imagePath: 'assets/images/chick.png', // Change to your post image asset path
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/jm.png',
          userName: 'Hallee Dumlan',
          postContent: 'miss u guys!',
          numOfLikes: 90,
          date: 'October 1',
          hasImage: true,
          imagePath: 'assets/images/play.png', // Change to your post image asset path
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/jm.png',
          userName: 'Hallee Dumlan',
          postContent: 'hanuto!',
          numOfLikes: 1,
          date: 'October 8',
          hasImage: true,
          imagePath: 'assets/images/shoe.png', // Change to your post image asset path
        ),

        NewsFeedCard(
          userAvatar: 'assets/images/oo.png',
          userName: 'Joel Embidd',
          postContent: 'init sa north korea --',
          numOfLikes: 101,
          date: 'December 11',
          hasImage: false,
        ),


        
      ],
    );
  }
}