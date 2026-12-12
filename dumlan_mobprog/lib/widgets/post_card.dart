
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

/// Shows a network image, an asset image, or a fallback when the path is
/// empty or fails to load.
Widget smartImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  Widget? fallback,
}) {
  final Widget placeholder =
      fallback ??
      Container(
        width: width,
        height: height ?? ScreenUtil().setHeight(200),
        color: Colors.grey[300],
        child: const Icon(
          Icons.image_not_supported,
          color: Colors.grey,
        ),
      );

  if (path.trim().isEmpty) return placeholder;

  if (path.startsWith('http')) {
    return Image.network(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, _, _) => placeholder,
    );
  }

  return Image.asset(
    path,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, _, _) => placeholder,
  );
}

class PostCard extends StatefulWidget {
  final String userName;
  final String userAvatar;
  final String profileImageUrl;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? imagePath;
  final String imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.userAvatar = '',
    this.profileImageUrl = '',
    this.numOfLikes = 200,
    this.numOfComments = 42,
    this.numOfShares = 5,
    this.hasImage = false,
    this.imagePath,
    this.imageUrl = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  // Like and Unlike functionality
  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likesCount--;
        _isLiked = false;
      } else {
        _likesCount++;
        _isLiked = true;
      }
    });
  }

  // Avatar image
  String get _avatarPath => widget.profileImageUrl.isNotEmpty
      ? widget.profileImageUrl
      : widget.userAvatar;

  // Post image
  String get _postImagePath =>
      widget.imageUrl.isNotEmpty
          ? widget.imageUrl
          : (widget.imagePath ?? '');

  bool get _showImage =>
      widget.imageUrl.isNotEmpty || widget.hasImage;

  // Open selected post details
  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: _likesCount,
          imageUrl: _showImage ? _postImagePath : '',
          profileImageUrl: _avatarPath,
        ),
      ),
    );
  }

  // Profile avatar
  Widget _avatar(double radius) {
    return ClipOval(
      child: smartImage(
        _avatarPath,
        width: radius * 2,
        height: radius * 2,
        fallback: Container(
          width: radius * 2,
          height: radius * 2,
          color: Colors.grey[300],
          child: Icon(
            Icons.person,
            size: radius * 1.4,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _openDetails,
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Avatar, Name, Date
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _avatar(ScreenUtil().setSp(20)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(
                            width: ScreenUtil().setWidth(3),
                          ),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post Content
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post image
              if (_showImage)
                smartImage(
                  _postImagePath,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(200),
                ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // 1. Stats Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: '$_likesCount',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                  ),
                  Row(
                    children: [
                      CustomText(
                        text: '${widget.numOfComments} Comments',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                      SizedBox(
                        width: ScreenUtil().setWidth(10),
                      ),
                      CustomText(
                        text: '${widget.numOfShares} Shares',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                    ],
                  ),
                ],
              ),

              const Divider(thickness: 1),

              // 2. Action Buttons Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: _isLiked
                          ? Colors.red
                          : Colors.grey.shade700,
                      size: ScreenUtil().setSp(18),
                    ),
                    label: CustomText(
                      text: 'Like',
                      fontSize: ScreenUtil().setSp(12),
                      color: _isLiked
                          ? Colors.red
                          : Colors.grey.shade700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.grey.shade700,
                      size: ScreenUtil().setSp(18),
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.redo_outlined,
                      color: Colors.grey.shade700,
                      size: ScreenUtil().setSp(18),
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),

              // 3. Most relevant filter
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomText(
                    text: 'Most relevant',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: Colors.grey.shade700,
                    size: ScreenUtil().setSp(20),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // 4. Comment Input Bar
              Row(
                children: [
                  _avatar(ScreenUtil().setSp(15)),
                  SizedBox(width: ScreenUtil().setWidth(8)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(12),
                        vertical: ScreenUtil().setHeight(8),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(20),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              text: 'Write a comment...',
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                          ),
                          Icon(
                            Icons.sticky_note_2_outlined,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                          SizedBox(
                            width: ScreenUtil().setWidth(6),
                          ),
                          Icon(
                            Icons.sentiment_satisfied_alt_outlined,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                          SizedBox(
                            width: ScreenUtil().setWidth(6),
                          ),
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                          SizedBox(
                            width: ScreenUtil().setWidth(6),
                          ),
                          Icon(
                            Icons.gif_box_outlined,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                          SizedBox(
                            width: ScreenUtil().setWidth(6),
                          ),
                          Icon(
                            Icons.face_outlined,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // 5. View comments footer
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
