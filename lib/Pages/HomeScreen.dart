import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store_ui_tutorial/Pages/ProductDetailPage.dart';
import 'package:nike_store_ui_tutorial/Utils/AppConstantsColor.dart';

import '../Animation/FadeAnimation.dart';
import '../Data/DummyData.dart';
import '../Models/ShoeModel.dart';
import '../Themes/AppTheme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCatagory = 0;
  int selectedFeature = 0;

  void SelectedCatagoryItem(int index) {
    setState(() {
      selectedCatagory = index;
    });
  }

  void SelectedFeatureItem(int index) {
    setState(() {
      selectedFeature = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppConstantsColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppConstantsColor.backgroundColor,
        title: Text(
          'Discover',
          style: AppThemes.homeAppBar,
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(CupertinoIcons.search)),
          IconButton(onPressed: () {}, icon: Icon(CupertinoIcons.bell)),
        ],
        elevation: 0,
      ),
      body: Column(
        children: [
          //Top shoe brand selection
          Container(
            height: size.height * 0.05,
            child: ListView.builder(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (ctx, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 6.0),
                    child: GestureDetector(
                      onTap: () => SelectedCatagoryItem(index),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                            fontSize: selectedCatagory == index ? 21 : 18,
                            fontWeight: selectedCatagory == index
                                ? FontWeight.w800
                                : FontWeight.w200,
                            color: selectedCatagory == index
                                ? AppConstantsColor.darkTextColor
                                : AppConstantsColor.unSelectedTextColor),
                      ),
                    ),
                  );
                }),
          ),
          SizedBox(
            height: size.height * 0.01,
          ),
          //side new featured shoe with its list
          Row(
            children: [
              Container(
                height: size.height * 0.4,
                width: size.width * 0.13,
                child: RotatedBox(
                  quarterTurns: -1,
                  child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemCount: featured.length,
                      itemBuilder: (ctx, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8),
                          child: GestureDetector(
                            onTap: () => SelectedFeatureItem(index),
                            child: Text(
                              featured[index],
                              style: TextStyle(
                                  fontSize: selectedFeature == index ? 21 : 18,
                                  fontWeight: selectedFeature == index
                                      ? FontWeight.w800
                                      : FontWeight.w200,
                                  color: selectedFeature == index
                                      ? AppConstantsColor.darkTextColor
                                      : AppConstantsColor.unSelectedTextColor),
                            ),
                          ),
                        );
                      }),
                ),
              ),
              Container(
                height: size.height * 0.4,
                width: size.width * 0.87,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: BouncingScrollPhysics(),
                    itemCount: availableShoes.length,
                    itemBuilder: (_, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                  shoeModel: availableShoes[index],
                                  isFromMoreSection: false)));
                        },
                        child: Hero(
                          tag: availableShoes[index].imgAddress,
                          child: Container(
                            margin: EdgeInsets.all(size.height * 0.01),
                            width: size.width * 0.6,
                            child: Stack(
                              children: [
                                Container(
                                  width: size.width * 0.52,
                                  decoration: BoxDecoration(
                                      color: availableShoes[index].modelColor,
                                      borderRadius: BorderRadius.circular(25)),
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  left: 0,
                                  child: Container(
                                    margin:
                                        EdgeInsets.only(left: 10, right: 30),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        FadeAnimation(
                                            delay: 1.5,
                                            child: Text(
                                              availableShoes[index].name,
                                              style: AppThemes.homeProductPrice,
                                            )),
                                        IconButton(
                                            onPressed: () {},
                                            icon: Icon(
                                              CupertinoIcons.suit_heart_fill,
                                              color: AppConstantsColor
                                                  .lightTextColor,
                                            ))
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 5,
                                  top: 45,
                                  child: Container(
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        FadeAnimation(
                                            delay: 1.5,
                                            child: Text(
                                              availableShoes[index].model,
                                              style: AppThemes.detailsAppBar,
                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 5,
                                  top: 85,
                                  child: Container(
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        FadeAnimation(
                                            delay: 1.5,
                                            child: Text(
                                              '\$ ${availableShoes[index].price.toString()}',
                                              style: AppThemes.homeProductPrice,
                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 10,
                                  right: 0,
                                  top: 100,
                                  child: FadeAnimation(
                                    delay: 2.5,
                                    child: RotationTransition(
                                      turns: AlwaysStoppedAnimation(-30 / 360),
                                      child: Image(
                                          width: size.width * 0.5,
                                          image: AssetImage(
                                              availableShoes[index]
                                                  .imgAddress)),
                                    ),
                                  ),
                                ),
                                Positioned(
                                    right: 45,
                                    bottom: 15,
                                    child: Icon(
                                      Icons.arrow_circle_right_sharp,
                                      color: Colors.white,
                                    )),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ],
          ),
          //bottom more option
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'More',
                  style: AppThemes.homeMoreText,
                ),
                Icon(Icons.arrow_forward)
              ],
            ),
          ),
          //more list
          Expanded(
            child: Container(
              height: size.height * 0.35,
              width: size.width,
              padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(),
                  itemCount: availableShoes.length,
                  itemBuilder: (_, index) {
                    ShoeModel shoe = availableShoes[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => ProductDetailPage(
                                shoeModel: availableShoes[index],
                                isFromMoreSection: true)));
                      },
                      child: Hero(
                        tag: shoe.model,
                        child: Container(
                          margin: EdgeInsets.only(
                              left: size.height * 0.01,
                              right: size.height * 0.01,
                              bottom: 10),
                          width: size.width * 0.5,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: AppConstantsColor.lightTextColor),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 0,
                                left: 3,
                                child: FadeAnimation(
                                  delay: 1.5,
                                  child: Container(
                                    width: size.width * 0.08,
                                    height: size.height * 0.12,
                                    padding: EdgeInsets.all(4),
                                    child: RotatedBox(
                                        quarterTurns: -1,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'NEW',
                                              style: AppThemes.homeGridNewText,
                                            ),
                                          ],
                                        )),
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(CupertinoIcons.heart),
                                ),
                              ),
                              Positioned(
                                left: 40,
                                right: 40,
                                bottom: 5,
                                child: FadeAnimation(
                                  delay: 2.5,
                                  child: RotationTransition(
                                    turns: AlwaysStoppedAnimation(-20 / 360),
                                    child: Container(
                                      height: size.height * 0.3,
                                      width: size.width * 0.4,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                        image: AssetImage(shoe.imgAddress),
                                      )),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 40,
                                left: 40,
                                bottom: 40,
                                child: FadeAnimation(
                                  delay: 1.5,
                                  child: FittedBox(
                                    child: Text(
                                      shoe.name + " " + shoe.model,
                                      style: AppThemes.homeGridNameAndModel,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: size.width * 0.20,
                                bottom: 15,
                                child: FadeAnimation(
                                  delay: 1.5,
                                  child: FittedBox(
                                    child: Text(
                                      "\$" + shoe.price.toString(),
                                      style: AppThemes.homeGridPrice,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
