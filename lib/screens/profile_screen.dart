import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suba_mobprog/constants.dart';
import 'package:suba_mobprog/widgets/custom_button.dart';
import 'package:suba_mobprog/widgets/custom_info.dart';
import 'package:suba_mobprog/widgets/custom_text.dart';
import 'package:suba_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/choi_cover_img.jpeg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const AssetImage(
                            'assets/images/choi_profile.jpeg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Yhvhan Suba',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '500k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '127',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return const Column(
      children: [
        PostCard(
          userName: 'Yhvhan Suba',
          postContent:
              'Long live Asian Baddies. #IloveABGS #Nihao #FeelingLikeJensenHuang',
          date: '2 hours ago',
          numOfLikes: 10,
          numOfComments: 4,
          numOfShares: 2,
          hasImage: true,
          imagePath: 'assets/images/asian_gf.jpg',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
        PostCard(
          userName: 'Yhvhan Suba',
          postContent:
              'Felt cute, might delete later. #TechCEO #LFChineseSpy #Nvidea',
          date: '3 hours ago',
          numOfLikes: 3000,
          numOfComments: 120,
          numOfShares: 45,
          hasImage: true,
          imagePath: 'assets/images/choi.jpg',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
        PostCard(
          userName: 'Yhvhan Suba',
          postContent: 'New profile pic check! What do you guys think?',
          date: '4 days ago',
          numOfLikes: 412,
          numOfComments: 63,
          numOfShares: 21,
          hasImage: true,
          imagePath: 'assets/images/choi_pfp.jpg',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
      ],
    );
  }

  Widget _about() {
    return const Column(
      children: [
        CustomInfo(
          name: 'Works',
          atProfiles: true,
          post: 'Founder & CEO at BaddiesHub',
          description: 'Building mobile apps and future Tech CEO',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
        CustomInfo(
          name: 'Education',
          atProfiles: true,
          post: 'Mobile Programming (INF245MWA)',
          description: 'Studying Flutter and mobile app development',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
        CustomInfo(
          name: 'Location',
          atProfiles: true,
          post: 'Lives in Manila, Philippines',
          description: 'Current hometown and base',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
        CustomInfo(
          name: 'Hobbies',
          atProfiles: true,
          post: 'Coding, Anime & Basketball',
          description: 'Iced coffee, late-night debugging, and weekend marathons',
          avatarImage: 'assets/images/choi_profile.jpeg',
        ),
      ],
    );
  }

  Widget _photos() {
    const photoAssets = [
      'assets/images/choi_profile.jpeg',
      'assets/images/choi_cover_img.jpeg',
      'assets/images/asian_gf.jpg',
      'assets/images/choi.jpg',
      'assets/images/choi_pfp.jpg',
      'assets/images/girl_wolfcut.jpg',
      'assets/images/kurosaki.jpg',
      'assets/images/rintatou.jpg',
      'assets/images/saku.jpg',
      'assets/images/yuusuke.jpg',
      'assets/images/cat_bad_eyesight.jpg',
      'assets/images/freaky_cat.jpg',
    ];

    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photoAssets
          .map(
            (path) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                path,
                fit: BoxFit.cover,
              ),
            ),
          )
          .toList(),
    );
  }
}
