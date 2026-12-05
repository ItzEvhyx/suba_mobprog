import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suba_mobprog/constants.dart';
import 'package:suba_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes = widget.numOfLikes;

  ImageProvider<Object> _imageProvider(String path) {
    final scheme = Uri.tryParse(path)?.scheme;
    if (scheme == 'http' || scheme == 'https') {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final screen = ScreenUtil();
    final horizontalPadding = EdgeInsets.symmetric(
      horizontal: screen.setWidth(20),
    );
    final postImage = widget.imageUrl.trim();
    final profileImage = widget.profileImageUrl.trim();
    final postDate = widget.date.trim();
    final avatarSize = screen.setWidth(40);
    final isLiked = _likes > widget.numOfLikes;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (postImage.isNotEmpty)
                Image(
                  image: _imageProvider(postImage),
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.grey,
                  ),
                ),
              SizedBox(height: screen.setHeight(20)),
              Padding(
                padding: horizontalPadding,
                child: Row(
                  children: [
                    if (profileImage.isEmpty)
                      const Icon(Icons.person)
                    else
                      ClipOval(
                        child: Image(
                          image: _imageProvider(profileImage),
                          width: avatarSize,
                          height: avatarSize,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => SizedBox.square(
                            dimension: avatarSize,
                            child: const Icon(Icons.person),
                          ),
                        ),
                      ),
                    SizedBox(width: screen.setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: screen.setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              if (postDate.isNotEmpty) ...[
                                Flexible(
                                  child: CustomText(
                                    text: postDate,
                                    fontSize: screen.setSp(15),
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(width: screen.setWidth(3)),
                              ],
                              Tooltip(
                                message: 'Public',
                                child: Icon(
                                  Icons.public,
                                  color: Colors.grey,
                                  size: screen.setSp(18),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              if (widget.postContent.trim().isNotEmpty) ...[
                SizedBox(height: screen.setHeight(10)),
                Padding(
                  padding: horizontalPadding,
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: screen.setSp(15),
                    color: Colors.black,
                  ),
                ),
              ],
              SizedBox(height: screen.setHeight(15)),
              const Divider(),
              Padding(
                padding: horizontalPadding,
                child: Wrap(
                  children: [
                    Tooltip(
                      message: 'Like',
                      child: _action(
                        isLiked
                            ? Icons.thumb_up_alt
                            : Icons.thumb_up_alt_outlined,
                        _likes == 0 ? 'Like' : _likes.toString(),
                        iconSize: screen.setSp(20),
                        onPressed: () => setState(() => _likes++),
                        highlighted: isLiked,
                      ),
                    ),
                    _action(
                      Icons.comment,
                      'Comment',
                      iconSize: screen.setSp(12),
                      onPressed: () {},
                    ),
                    _action(
                      Icons.share,
                      'Share',
                      iconSize: screen.setSp(12),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _action(
    IconData icon,
    String label, {
    required double iconSize,
    required VoidCallback onPressed,
    bool highlighted = false,
  }) {
    final color = highlighted ? fbSecondary : fbDarkPrimary;
    return TextButton.icon(
      onPressed: onPressed,
      style: highlighted
          ? TextButton.styleFrom(backgroundColor: fbTextColorWhite)
          : null,
      icon: Icon(icon, color: color, size: iconSize),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: color,
      ),
    );
  }
}
