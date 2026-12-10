import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rolda_mobprog/widgets/custom_text.dart';
import 'package:rolda_mobprog/constants.dart';
import 'package:rolda_mobprog/screens/details_screen.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = 'Today',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final profileImage = name == 'Steve Rogers'
        ? 'assets/images/steverogers.jpg'
        : 'assets/images/tonystark.jpg';

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: post,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: profileImage,
              isLiked: false,
              onLikeChanged: (likes, isLiked) {},
            ),
          ),
        );
      },
      child: Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(20),
            backgroundImage: AssetImage(profileImage),
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: fbTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbTextPrimary,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbTextSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ), // Row
      ), // Container
    ); // InkWell
  }
}

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,

    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;

  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (!atProfiles) {
            Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: avatarImage ?? '',
                      isLiked: false,
                      onLikeChanged: (likes, isLiked) {},
                    ), // DetailScreen
                  ), // MaterialPageRoute
                );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundImage: avatarImage != null
                  ? NetworkImage(avatarImage!)
                  : null,
              child: avatarImage == null ? Icon(Icons.person) : null,
            ), // CircleAvatar
            SizedBox(width: ScreenUtil().setSp(10)),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.w800,
                ), // CustomText
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbDarkPrimary,
                ), // CustomText
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                  fontStyle: FontStyle.italic,
                ), // CustomText
              ],
            ), // Column
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ), // Row
      ), // InkWell
    ); // Container
  }
}
