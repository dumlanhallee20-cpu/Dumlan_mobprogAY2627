
import 'package:flutter/material.dart';
import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? profileImageUrl;
  final String? date;
  final int? numOfLikes;
  final Widget? icon;

  // Details of the actual News Feed post
  final String? targetUserName;
  final String? targetPostContent;
  final String? targetDate;
  final int? targetNumOfLikes;
  final String? targetPostImageUrl;
  final String? targetProfileImageUrl;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.profileImageUrl,
    this.date,
    this.numOfLikes,
    this.icon,
    this.targetUserName,
    this.targetPostContent,
    this.targetDate,
    this.targetNumOfLikes,
    this.targetPostImageUrl,
    this.targetProfileImageUrl,
  });

  Widget _leading() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      if (imageUrl!.startsWith('http')) {
        return CircleAvatar(
          backgroundImage: NetworkImage(imageUrl!),
        );
      }

      return CircleAvatar(
        backgroundImage: AssetImage(imageUrl!),
      );
    }

    return const CircleAvatar(
      child: Icon(Icons.person),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _leading(),
      title: Text(name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Posted: $post'),
          Text(description),
          if (date != null) Text(date!),
        ],
      ),
      trailing: icon,

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: targetUserName ?? name,
              postContent: targetPostContent ?? description,
              date: targetDate ?? date ?? '',
              numOfLikes: targetNumOfLikes ?? numOfLikes ?? 0,
              imageUrl: targetPostImageUrl ?? '',
              profileImageUrl:
                  targetProfileImageUrl ?? profileImageUrl ?? '',
            ),
          ),
        );
      },
    );
  }
}
