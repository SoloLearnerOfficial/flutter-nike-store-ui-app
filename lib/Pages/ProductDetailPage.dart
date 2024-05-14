import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nike_store_ui_tutorial/Pages/HomePage.dart';
import 'package:nike_store_ui_tutorial/Pages/HomeScreen.dart';
import 'package:nike_store_ui_tutorial/Themes/AppTheme.dart';
import 'package:nike_store_ui_tutorial/Utils/AppConstantsColor.dart';

import '../Animation/FadeAnimation.dart';
import '../Data/DummyData.dart';
import '../Models/ShoeModel.dart';

class ProductDetailPage extends StatefulWidget {
  ShoeModel shoeModel;
  bool isFromMoreSection;
  ProductDetailPage({required this.shoeModel, required this.isFromMoreSection});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  List<String> _country = ['UK', 'USA'];
  int selectedCountry = 0;
  int selectedSize = 0;

  void selectCountry(int index) {
    setState(() {
      selectedCountry = index;
    });
  }

  void selectedSizeMethod(int index) {
    setState(() {
      selectedSize = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppConstantsColor.backgroundColor,
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.of(context)
        //         .push(MaterialPageRoute(builder: (context) => HomePage()));
        //   },
        //   icon: Icon(CupertinoIcons.back),
        // ),
        title: Text(
          widget.shoeModel.name,
          style: AppThemes.homeGridNameAndModel.copyWith(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(CupertinoIcons.heart))
        ],
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            //top shoe image
            Container(
              height: size.height * 0.45,
              width: size.width,
              child: Stack(
                children: [
                  Positioned.fill(
                    left: 50,
                    bottom: 20,
                    child: FadeAnimation(
                      delay: 1.5,
                      child: Container(
                        decoration: BoxDecoration(
                          color: widget.shoeModel.modelColor,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(1500),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 50,
                    top: 50,
                    child: Hero(
                      tag: widget.isFromMoreSection
                          ? widget.shoeModel.model
                          : widget.shoeModel.imgAddress,
                      child: FadeAnimation(
                        delay: 2.5,
                        child: RotationTransition(
                          turns: AlwaysStoppedAnimation(-20 / 360),
                          child: Image(
                              width: size.width * 0.75,
                              height: size.width * 0.75,
                              image: AssetImage(widget.shoeModel.imgAddress)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // list of shoe image
            FadeAnimation(
              delay: 2.5,
              child: Container(
                height: size.height * 0.1,
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                      4,
                      (index) => index == 3
                          ? Container(
                              width: size.width * 0.2,
                              height: size.height * 0.8,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.grey,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(widget.shoeModel.imgAddress),
                                  Positioned(
                                      child: Icon(
                                    CupertinoIcons.play_circle_fill,
                                    color: AppConstantsColor.lightTextColor,
                                  ))
                                ],
                              ),
                            )
                          : Container(
                              width: size.width * 0.2,
                              height: size.height * 0.8,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: AppConstantsColor.backgroundColor,
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                      image: AssetImage(
                                          widget.shoeModel.imgAddress))),
                            )),
                ),
              ),
            ),
            //Product name and price
            FadeAnimation(
              delay: 3,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.shoeModel.model,
                      style: AppThemes.homeMoreText,
                    ),
                    Text(
                      '\$' + widget.shoeModel.price.toString(),
                      style: AppThemes.homeMoreText,
                    ),
                  ],
                ),
              ),
            ),
            //Shoe discription
            FadeAnimation(
              delay: 3,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                  softWrap: true,
                  maxLines: null,
                  style: AppThemes.detailsProductDescriptions,
                ),
              ),
            ),
            // More Details
            FadeAnimation(
              delay: 3,
              child: Container(
                height: size.height * 0.03,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Text(
                      'MORE DETAILS',
                      style: AppThemes.detailsProductDescriptions
                          .copyWith(decoration: TextDecoration.underline),
                    )
                  ],
                ),
              ),
            ),
            // size and country selection
            FadeAnimation(
              delay: 3,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Size',
                      style: AppThemes.homeMoreText,
                    ),
                    Container(
                      width: size.width * 0.5,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: _country
                              .asMap()
                              .entries
                              .map((e) => TextButton(
                                    child: Text(
                                      _country[e.key],
                                      style: AppThemes.homeMoreText.copyWith(
                                          color: selectedCountry == e.key
                                              ? AppConstantsColor.darkTextColor
                                              : Colors.grey,
                                          fontSize: selectedCountry == e.key
                                              ? 21
                                              : 17),
                                    ),
                                    onPressed: () {
                                      selectCountry(e.key);
                                    },
                                  ))
                              .toList()),
                    ),
                  ],
                ),
              ),
            ),
            // Sizes chart
            FadeAnimation(
              delay: 3,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: size.width * 0.25,
                      height: size.height * 0.05,
                      child: Row(
                        children: [
                          Text(
                            'Try Now',
                            style: AppThemes.homeProductName.copyWith(
                                color: AppConstantsColor.darkTextColor),
                          ),
                          Spacer(),
                          RotatedBox(
                              quarterTurns: -1,
                              child: FaIcon(FontAwesomeIcons.shoePrints)),
                        ],
                      ),
                    ),
                    Container(
                      width: size.width * 0.65,
                      height: size.height * 0.055,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: sizes.length,
                          itemBuilder: (_, index) {
                            return GestureDetector(
                              onTap: () {
                                selectedSizeMethod(index);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 2),
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                child: Center(
                                  child: Text(
                                    sizes[index].toString(),
                                    style: AppThemes.homeMoreText.copyWith(
                                      color: selectedSize == index
                                          ? AppConstantsColor.lightTextColor
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                                decoration: BoxDecoration(
                                    color: selectedSize == index
                                        ? AppConstantsColor.darkTextColor
                                        : AppConstantsColor.lightTextColor,
                                    border: Border.all(
                                        color: Colors.grey, width: 1),
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          }),
                    ),
                  ],
                ),
              ),
            ),
            // add to bag button
            FadeAnimation(
              delay: 3,
              child: GestureDetector(
                onTap: () {
                  addProductInBag(widget.shoeModel, context);
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      color: widget.shoeModel.modelColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Text(
                      'ADD TO BAG',
                      style: AppThemes.homeProductName,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
