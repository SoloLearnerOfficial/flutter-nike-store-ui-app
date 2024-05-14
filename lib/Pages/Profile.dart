import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store_ui_tutorial/Utils/AppConstantsColor.dart';

import '../Animation/FadeAnimation.dart';
import '../Data/DummyData.dart';
import '../Themes/AppTheme.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int selectedStatus = 0;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: FadeAnimation(
            delay: 1.5,
            child: Text(
              'My Profile',
              style: AppThemes.profileAppBarTitle,
            ),
          ),
          actions: [
            Icon(
              Icons.more_vert,
              color: AppConstantsColor.darkTextColor,
            )
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: size.width,
              height: size.height * 0.3,
              child: Column(
                children: [
                  // profile part
                  Container(
                    width: size.width,
                    height: size.height * 0.15,
                    child: Row(
                      children: [
                        FadeAnimation(
                          delay: 1.5,
                          child: Container(
                            width: size.width * 0.4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    child: FlutterLogo(),
                                    radius: 40,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: size.width * 0.6,
                          padding: EdgeInsets.all(5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FadeAnimation(
                                delay: 1.5,
                                child: Text(
                                  'Rithik',
                                  style: AppThemes.profileDevName,
                                ),
                              ),
                              FadeAnimation(
                                delay: 1.5,
                                child: Text(
                                  'Flutter Developer',
                                  style: AppThemes.bagEmptyListSubTitle,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  // status part
                  Container(
                    width: size.width,
                    height: size.height * 0.13,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 7),
                          child: FadeAnimation(
                            delay: 2,
                            child: Text(
                              'My Status',
                              style: AppThemes.detailsProductDescriptions,
                            ),
                          ),
                        ),
                        FadeAnimation(
                          delay: 2,
                          child: Container(
                            width: size.width,
                            height: size.height * 0.08,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: userStatus.length,
                                itemBuilder: (_, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedStatus = index;
                                      });
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(15),
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: selectedStatus == index
                                            ? userStatus[index].selectColor
                                            : userStatus[index].unSelectColor,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(userStatus[index].emoji),
                                          Text(userStatus[index].txt)
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            //Dashboard part
            Container(
              width: size.width,
              height: size.height * 0.3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 7),
                    child: FadeAnimation(
                      delay: 2,
                      child: Text(
                        'Dashboard',
                        style: AppThemes.detailsProductDescriptions,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FadeAnimation(
                      delay: 2.5,
                      child: Row(
                        children: [
                          Container(
                            width: size.width * 0.2,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: Colors.green, shape: BoxShape.circle),
                              child: Icon(Icons.shopping_bag_outlined),
                            ),
                          ),
                          Container(
                            width: size.width * 0.5,
                            child: Text(
                              'Payments',
                              style: AppThemes.profileRepeatedListTileTitle,
                            ),
                          ),
                          Container(
                            width: size.width * 0.2,
                            padding: EdgeInsets.all(10),
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(20)),
                            child: Center(
                              child: Text(
                                '2 New >',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FadeAnimation(
                      delay: 2.5,
                      child: Row(
                        children: [
                          Container(
                            width: size.width * 0.2,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: Colors.yellow, shape: BoxShape.circle),
                              child: Icon(CupertinoIcons.heart_circle),
                            ),
                          ),
                          Container(
                            width: size.width * 0.5,
                            child: Text(
                              'Achievements',
                              style: AppThemes.profileRepeatedListTileTitle,
                            ),
                          ),
                          Container(
                            width: size.width * 0.2,
                            padding: EdgeInsets.all(10),
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20)),
                            child: Center(
                              child: Icon(CupertinoIcons.forward),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FadeAnimation(
                      delay: 2.5,
                      child: Row(
                        children: [
                          Container(
                            width: size.width * 0.2,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: Colors.grey, shape: BoxShape.circle),
                              child: Icon(
                                Icons.security,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            width: size.width * 0.3,
                            child: Text(
                              'Privacy',
                              style: AppThemes.profileRepeatedListTileTitle,
                            ),
                          ),
                          Container(
                            width: size.width * 0.4,
                            padding: EdgeInsets.all(10),
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(20)),
                            child: Center(
                              child: Text(
                                'Action Needed >',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //My acccount
            FadeAnimation(
              delay: 2.5,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 3),
                child: Text(
                  'My Account',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),
            //Switch to other account
            FadeAnimation(
              delay: 2.5,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 3),
                child: Text(
                  'Switch to Other Account',
                  style: TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            //Log out
            FadeAnimation(
              delay: 2.5,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 3),
                child: Text(
                  'Log Out',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
