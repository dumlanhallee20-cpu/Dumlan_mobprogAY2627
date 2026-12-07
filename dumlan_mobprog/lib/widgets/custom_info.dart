import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl; // network URL, asset path, or empty
  final Widget? icon; // optional custom icon

  Widget _fallbackIcon() {
    return Icon(Icons.person, size: ScreenUtil().setSp(50));
  }

  Widget _leading() {
    if (icon != null) return icon!;
    if (imageUrl.trim().isEmpty) return _fallbackIcon();

    final double size = ScreenUtil().setSp(50);

    final Widget image = imageUrl.startsWith('http')
        ? Image.network(
            imageUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallbackIcon(),
          )
        : Image.asset(
            imageUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallbackIcon(),
          );

    return ClipRRect(borderRadius: BorderRadius.circular(8), child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}