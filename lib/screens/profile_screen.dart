
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rolda_mobprog/widgets/custom_text.dart';
import 'package:rolda_mobprog/widgets/custom_button.dart';
import 'package:rolda_mobprog/widgets/post_card.dart';
import 'package:rolda_mobprog/constants.dart';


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
                          'assets/images/1.jpg',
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
                          backgroundImage: AssetImage(
                            'assets/images/profile.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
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
                      text: 'Karl Rolda',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '5K',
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
                          text: '500',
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
                child: TabBarView(
                  children: [_posts(), _about(), _photos()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _posts() {
  return Column(
    children: [
      NewsfeedCard(
        userName: 'Karl Rolda',
        postContent: 'Tambay sa gedli',
        date: 'Today at 10:30 AM',
        numOfLikes: 1200,
        avatarImage: 'assets/images/profile.jpg',
        hasImage: true,
        postImage: 'assets/images/1.jpg',
      ),
      NewsfeedCard(
        userName: 'Karl Rolda',
        postContent: 'Overall Champion',
        date: 'Yesterday at 3:45 PM',
        numOfLikes: 850,
        avatarImage: 'assets/images/profile.jpg',
        hasImage: true,
        postImage: 'assets/images/ivory2.jpg',
      ),
      NewsfeedCard(
        userName: 'Karl Rolda',
        postContent: 'MNyarrr',
        date: '2 days ago at 1:15 PM',
        numOfLikes: 950,
        avatarImage: 'assets/images/profile.jpg',
        hasImage: true,
        postImage: 'assets/images/profile.jpg',
      ),
    ],
  );
}

Widget _about() {
  return Column(
    children: [
      ListTile(
        leading: Icon(Icons.work_outline),
        title: Text('Works'),
        subtitle: Text('Krusty Krab'),
      ),
      ListTile(
        leading: Icon(Icons.school_outlined),
        title: Text('Education'),
        subtitle: Text('National University'),
      ),
      ListTile(
        leading: Icon(Icons.favorite_border),
        title: Text('Hobbies'),
        subtitle: Text('Tambay'),
      ),
    ],
  );
}

Widget _photos() {
  return GridView.count(
    primary: false,
    padding: const EdgeInsets.all(20),
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    crossAxisCount: 2,
    children: <Widget>[
      Image.asset(
        'assets/images/ivory1.JPG',
        fit: BoxFit.cover,
      ),
      Container(
        padding: const EdgeInsets.all(8),
        color: Colors.teal[100],
        child: Image.asset(
          'assets/images/ivory2.JPG',
          fit: BoxFit.cover,
        ),
      ),
      Container(
        padding: const EdgeInsets.all(8),
        color: Colors.teal[200],
        child: Image.asset(
          'assets/images/ivory3.JPG',
          fit: BoxFit.cover,
        ),
      ),
      Container(
        padding: const EdgeInsets.all(8),
        color: Colors.teal[300],
        child: Image.asset(
          'assets/images/ivory4.JPG',
          fit: BoxFit.cover,
        ),
      ),
    ],
  );
}
