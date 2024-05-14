import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nike_store_ui_tutorial/Animation/FadeAnimation.dart';
import '../Data/DummyData.dart';
import '../Themes/AppTheme.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: size.height,
          width: size.width,
          child: Column(
            children: [
              // My Bag title
              FadeAnimation(
                delay: 1.5,
                child: Container(
                  height: size.height * 0.09,
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'My Bag',
                        style: AppThemes.bagEmptyListTitle,
                      ),
                      Text(
                        'Total ${'2'} Items',
                        style: AppThemes.bagEmptyListSubTitle,
                      )
                    ],
                  ),
                ),
              ),
              itemsOnBag.isEmpty
                  ? Expanded(
                      child: FadeAnimation(
                        delay: 2.5,
                        child: Center(
                          child: Container(
                            child: Text(
                              'Hurry Garb your favourite shoes.\nBefore sale is over!!!',
                              style: AppThemes.bagEmptyListSubTitle
                                  .copyWith(fontWeight: FontWeight.w700),
                              softWrap: true,
                              maxLines: 2,
                            ),
                          ),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: size.width,
                              child: Column(children: [
                                Container(
                                  height: size.height * 0.67,
                                  width: size.width,
                                  child: ListView.builder(
                                      itemCount: itemsOnBag.length,
                                      itemBuilder: (_, index) {
                                        return Container(
                                          width: size.width,
                                          height: size.height * 0.2,
                                          margin: EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                height: size.height,
                                                width: size.width * 0.35,
                                                margin:
                                                    EdgeInsets.only(right: 5),
                                                child: Stack(
                                                  children: [
                                                    FadeAnimation(
                                                      delay: 1.5,
                                                      child: Positioned.fill(
                                                        child: Container(
                                                          margin:
                                                              EdgeInsets.all(
                                                                  16),
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20),
                                                              color: itemsOnBag[
                                                                      index]
                                                                  .modelColor),
                                                        ),
                                                      ),
                                                    ),
                                                    FadeAnimation(
                                                      delay: 2.5,
                                                      child: Positioned.fill(
                                                        bottom: 10,
                                                        child:
                                                            RotationTransition(
                                                          turns:
                                                              AlwaysStoppedAnimation(
                                                                  -40 / 360),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                image: DecorationImage(
                                                                    image: AssetImage(
                                                                        itemsOnBag[index]
                                                                            .imgAddress))),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  color: Colors.white,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      FadeAnimation(
                                                        delay: 1.5,
                                                        child: FittedBox(
                                                          child: Text(
                                                            itemsOnBag[index]
                                                                    .name
                                                                    .toUpperCase() +
                                                                "-" +
                                                                itemsOnBag[
                                                                        index]
                                                                    .model
                                                                    .toUpperCase(),
                                                            style: AppThemes
                                                                .detailsProductDescriptions,
                                                          ),
                                                        ),
                                                      ),
                                                      FadeAnimation(
                                                        delay: 1.5,
                                                        child: FittedBox(
                                                          child: Text(
                                                            '\$' +
                                                                itemsOnBag[
                                                                        index]
                                                                    .price
                                                                    .toString(),
                                                            style: AppThemes
                                                                .bagProductPrice,
                                                          ),
                                                        ),
                                                      ),
                                                      Row(
                                                        children: [
                                                          FadeAnimation(
                                                            delay: 1.5,
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {},
                                                              child: Container(
                                                                width: 23,
                                                                height: 25,
                                                                margin: EdgeInsets
                                                                    .only(
                                                                        right:
                                                                            5,
                                                                        top: 5,
                                                                        bottom:
                                                                            5),
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(
                                                                                5),
                                                                    color: Colors
                                                                        .black12),
                                                                child: Center(
                                                                    child:
                                                                        FaIcon(
                                                                  Icons.remove,
                                                                  size: 15,
                                                                )),
                                                              ),
                                                            ),
                                                          ),
                                                          FadeAnimation(
                                                            delay: 2,
                                                            child: FittedBox(
                                                              child: Text(
                                                                '1',
                                                                style: AppThemes
                                                                    .bagSumOfItemOnBag,
                                                              ),
                                                            ),
                                                          ),
                                                          FadeAnimation(
                                                            delay: 2.5,
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {},
                                                              child: Container(
                                                                width: 23,
                                                                height: 25,
                                                                margin: EdgeInsets
                                                                    .only(
                                                                        left: 5,
                                                                        top: 5,
                                                                        bottom:
                                                                            5),
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(
                                                                                5),
                                                                    color: Colors
                                                                        .black12),
                                                                child: Center(
                                                                    child:
                                                                        FaIcon(
                                                                  Icons.add,
                                                                  size: 15,
                                                                )),
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                ),
                                Container(
                                  height: size.height * 0.1,
                                  width: size.width,
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 5, vertical: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            FadeAnimation(
                                              delay: 1.5,
                                              child: FittedBox(
                                                child: Text(
                                                  'Total',
                                                  style: AppThemes
                                                      .bagEmptyListSubTitle,
                                                ),
                                              ),
                                            ),
                                            FadeAnimation(
                                              delay: 1.5,
                                              child: FittedBox(
                                                child: Text(
                                                  '\$ ${itemsOnBag[0].price.toString()}',
                                                  style:
                                                      AppThemes.bagTotalPrice,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      FadeAnimation(
                                        delay: 3,
                                        child: GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            margin: EdgeInsets.symmetric(
                                              horizontal: 20,
                                            ),
                                            padding: EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                                color: Colors.pinkAccent,
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: Center(
                                              child: Text(
                                                'ADD TO BAG',
                                                style:
                                                    AppThemes.homeProductName,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ]),
                            ),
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
}
