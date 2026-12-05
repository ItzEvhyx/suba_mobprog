import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suba_mobprog/constants.dart';
import 'package:suba_mobprog/screens/detail_screen.dart';
import 'package:suba_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profilePic,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String? profilePic;
  final String? avatarImage;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  bool _isNetworkPath(String path) {
    final trimmed = path.trim().toLowerCase();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  Widget _buildAvatar(String path, {required double radius}) {
    final size = radius * 2;

    Widget fallback() => CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: icon,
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

  void _openDetails(BuildContext context, String profileImageUrl) {
    if (atProfiles) {
      debugPrint('Navigating to profile of $name');
      return;
    }

    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(
          userName: name,
          postContent: post,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: imageUrl,
          profileImageUrl: profileImageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = ScreenUtil();
    final avatar = avatarImage?.trim() ?? '';
    final resolvedAvatar = avatar.isNotEmpty
        ? avatar
        : profilePic?.trim() ?? '';

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () => _openDetails(context, resolvedAvatar),
        child: Padding(
          padding: EdgeInsets.all(screen.setSp(15)),
          child: Row(
            children: [
              _buildAvatar(resolvedAvatar, radius: screen.setSp(25)),
              SizedBox(width: screen.setSp(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: name,
                      fontSize: screen.setSp(20),
                      color: fbDarkPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                    CustomText(
                      text: 'Posted: $post',
                      fontSize: screen.setSp(13),
                      color: fbDarkPrimary,
                    ),
                    CustomText(
                      text: description,
                      fontSize: screen.setSp(12),
                      color: fbDarkPrimary,
                      fontStyle: FontStyle.italic,
                    ),
                    if (!atProfiles) ...[
                      SizedBox(height: screen.setHeight(4)),
                      Row(
                        children: [
                          if (date.trim().isNotEmpty) ...[
                            Flexible(
                              child: CustomText(
                                text: date,
                                fontSize: screen.setSp(12),
                                color: Colors.grey.shade700,
                              ),
                            ),
                            SizedBox(width: screen.setWidth(4)),
                          ],
                          Tooltip(
                            message: 'Public',
                            child: Icon(
                              Icons.public,
                              color: Colors.grey.shade700,
                              size: screen.setSp(14),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }
}
