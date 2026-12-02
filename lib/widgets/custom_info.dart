import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suba_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profilePic,
    this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String? profilePic;
  final String? avatarImage;

  bool _isNetworkPath(String path) {
    final trimmed = path.trim().toLowerCase();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  Widget _buildAvatar(String? rawPath, {double radius = 22}) {
    final path = rawPath?.trim() ?? '';
    final size = radius * 2;

    Widget fallback() => CircleAvatar(
          radius: radius,
          backgroundColor: Colors.grey[300],
          child: Icon(Icons.person, size: radius, color: Colors.black54),
        );

    if (path.isEmpty) {
      return fallback();
    }

    if (_isNetworkPath(path)) {
      return ClipOval(
        child: Image.network(
          path,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => fallback(),
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final resolvedAvatar =
        (avatarImage != null && avatarImage!.trim().isNotEmpty)
            ? avatarImage
            : (profilePic != null && profilePic!.trim().isNotEmpty)
                ? profilePic
                : '';

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildAvatar(resolvedAvatar, radius: 22),
          SizedBox(width: ScreenUtil().setSp(10)),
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
                  text: 'Post: $post',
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
