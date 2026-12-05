import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suba_mobprog/widgets/custom_info.dart';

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
      child: Column(
        children: const [
          CustomInfo(
            name: 'Yhvhan Suba',
            post: 'Late-night lighting and double peace signs.',
            description: 'Shared a photo',
            date: '2 hours ago',
            numOfLikes: 10,
            avatarImage: 'assets/images/choi_profile.jpeg',
            imageUrl: 'assets/images/asian_gf.jpg',
          ),
          Divider(),
        ],
      ),
    );
  }
}
