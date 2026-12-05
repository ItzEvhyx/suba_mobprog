import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:suba_mobprog/constants.dart';
import 'package:suba_mobprog/screens/detail_screen.dart';
import 'package:suba_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final int? numOfComments;
  final int? numOfShares;
  final bool? hasImage;
  final String? imagePath;
  final String? profilePic;
  final String? avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.numOfComments,
    this.numOfShares,
    this.hasImage,
    this.imagePath,
    this.profilePic,
    this.avatarImage,
  });

  bool _isNetworkPath(String path) {
    final trimmed = path.trim().toLowerCase();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  Widget _buildAvatar(String? rawPath, {double radius = 20}) {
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

  Widget _buildPostImage() {
    if (hasImage != true) {
      return const SizedBox.shrink();
    }

    final path = imagePath?.trim() ?? '';
    Widget fallback() => Container(
      height: ScreenUtil().setHeight(180),
      width: double.infinity,
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        size: 40,
        color: Colors.grey,
      ),
    );

    if (path.isEmpty) {
      return fallback();
    }

    if (_isNetworkPath(path)) {
      return Image.network(
        path,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback(),
    );
  }

  void _openDetails(BuildContext context, String profileImageUrl) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes ?? 0,
          imageUrl: hasImage == true ? imagePath ?? '' : '',
          profileImageUrl: profileImageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    final avatar = avatarImage?.trim() ?? '';
    final resolvedAvatar = avatar.isNotEmpty
        ? avatar
        : profilePic?.trim() ?? '';

    final content = Padding(
      padding: EdgeInsets.all(screenUtilSp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _buildAvatar(resolvedAvatar, radius: 20),
              SizedBox(width: screenUtilWidth),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: userName,
                    fontSize: screenUtilFontUserNameSize,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomText(
                        text: date,
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(3)),
                      Icon(
                        Icons.public,
                        color: Colors.grey,
                        size: screenUtilIconSize,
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

          // post Content
          CustomText(
            text: postContent,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(5)),

          _buildPostImage(),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () {
                  // print('Like button pressed');
                },
                icon: const Icon(Icons.thumb_up, color: fbPrimary),
                label: CustomText(
                  text: (numOfLikes ?? 0).toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.comment, color: fbDarkPrimary),
                label: CustomText(
                  text: 'Comment (${numOfComments ?? 0})',
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.redo, color: fbDarkPrimary),
                label: CustomText(
                  text: 'Share (${numOfShares ?? 0})',
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                ),
              ),
            ],
          ),

          Row(
            children: [
              _buildAvatar('assets/images/choi_pfp.jpg', radius: 15),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    ScreenUtil().setWidth(10),
                    0,
                    0,
                    0,
                  ),
                  alignment: Alignment.centerLeft,
                  height: ScreenUtil().setHeight(25),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenUtil().setSp(10)),
                    ),
                  ),
                  child: CustomText(
                    text: 'Write a comment...',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: ScreenUtil().setHeight(10)),

          CustomText(
            text: 'View all comments',
            fontSize: ScreenUtil().setSp(12),
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ],
      ),
    );

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetails(context, resolvedAvatar),
        child: content,
      ),
    );
  }
}
