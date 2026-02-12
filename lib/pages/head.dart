import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/cart_api.dart';
import 'package:time_client_server/data/product_api.dart';
import 'package:time_client_server/data/stock_api.dart';
import 'package:time_client_server/presentation/product/product_response.dart';
import 'package:time_client_server/presentation/stock/stock_response.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Head extends StatefulWidget {
  const Head({super.key});

  @override
  State<Head> createState() => _HeadState();
}

class _HeadState extends State<Head> {
  final _controllerSearch = TextEditingController();

  String? sex;

  Future<void> _update() async {
    final response = await _productApi.getProduct(type: sex);
    setState(() {
      products = response;
    });
  }

  List<StockResponse> _stocks = [];
  late final _client;
  late final _stockApi;
  late final _cartApi;

  Future<void> _init() async {
    final response = await _stockApi.get();
    await _update();
    setState(() {
      _stocks = response;
    });
  }

  List products = [];

  void _openSheet(ProductResponse product) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        Orientation orientation = MediaQuery.of(context).orientation;
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(14),
              topLeft: Radius.circular(14),
            ),
          ),
          width: MediaQuery.of(context).size.width,
          height: orientation == Orientation.portrait ? 636.h : 636,
          child: Stack(
            children: [
              Positioned(
                left: orientation == Orientation.portrait ? 20.w : 20,
                top: orientation == Orientation.portrait ? 24.h : 24,
                child: SizedBox(
                  width: orientation == Orientation.portrait ? 267.w : 267,
                  height: orientation == Orientation.portrait ? 56.h : 56,
                  child: Text(
                    product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: orientation == Orientation.portrait
                          ? 20.sp
                          : 20,
                      height: 28 / 20,
                      letterSpacing: 0.38,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: orientation == Orientation.portrait ? 24.h : 24,
                right: orientation == Orientation.portrait ? 20.w : 20,
                child: GestureDetector(
                  child: SvgPicture.asset(
                    'icons/dismiss.svg',
                    package: 'time_ui_kit',
                    height: orientation == Orientation.portrait ? 24.h : 24,
                    width: orientation == Orientation.portrait ? 24.w : 24,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Positioned(
                top: orientation == Orientation.portrait ? 100.h : 100,
                left: orientation == Orientation.portrait ? 20.w : 20,
                child: Text(
                  'Описание',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: orientation == Orientation.portrait ? 16.sp : 16,
                    height: 20 / 16,
                    letterSpacing: -0.32,
                    color: Color.fromRGBO(147, 147, 150, 1),
                  ),
                ),
              ),
              Positioned(
                top: orientation == Orientation.portrait ? 128.h : 128,
                left: orientation == Orientation.portrait ? 20.w : 20,
                right: orientation == Orientation.portrait ? 20.w : 20,
                child: Text(
                  product.description,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    height: 20 / 15,
                    letterSpacing: 0,
                  ),
                ),
              ),
              Positioned(
                left: orientation == Orientation.portrait ? 20.w : 20,
                bottom: orientation == Orientation.portrait ? 139.h : 139,
                child: Text(
                  'Примерный расход:',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 14.sp : 14,
                    height: 20 / 14,
                    letterSpacing: 0,
                    color: Color.fromRGBO(147, 147, 150, 1),
                  ),
                ),
              ),
              Positioned(
                bottom: orientation == Orientation.portrait ? 115.h : 115,
                left: orientation == Orientation.portrait ? 20.w : 20,
                child: Text(
                  product.expense,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: orientation == Orientation.portrait ? 16.sp : 16,
                    height: 20 / 16,
                    letterSpacing: -0.32,
                  ),
                ),
              ),
              Positioned(
                left: orientation == Orientation.portrait ? 20.w : 20,
                right: orientation == Orientation.portrait ? 20.w : 20,
                bottom: orientation == Orientation.portrait ? 40.h : 40,
                child: BigButton(
                  color: BigButtonColor.blue,
                  onTap: () async {
                    await _cartApi.addProductInCart(product.id);
                    await _update();
                    Navigator.pop(context);
                  },
                  text: 'Добавить за ${product.price} ₽',
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  late final _productApi;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _client = Provider.of<Client>(context, listen: false);
    _stockApi = StockApi(_client);
    _cartApi = CartApi(_client);
    _productApi = ProductApi(_client);
    _controllerSearch.addListener(() {
      setState(() {});
    });
    _init();
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Center(
              child: Container(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                margin: EdgeInsets.only(
                  top:
                      (orientation == Orientation.portrait ? 68.h : 68) -
                      MediaQuery.of(context).padding.top,
                  bottom: orientation == Orientation.portrait ? 32.h : 32,
                ),
                child: Search(controller: _controllerSearch),
              ),
            ),
            Center(
              child: Container(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                child: Text(
                  'Акции и новости',
                  style: TextStyle(
                    color: Color.fromRGBO(147, 147, 150, 1),
                    fontWeight: FontWeight.w600,
                    fontSize: orientation == Orientation.portrait ? 17.sp : 17,
                    height: 24 / 17,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _stocks
                      .map(
                        (item) => Container(
                          margin: EdgeInsets.only(
                            right: orientation == Orientation.portrait
                                ? 16.w
                                : 16,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [
                                HexColor(item.colorStart),
                                HexColor(item.colorEnd),
                              ],
                            ),
                          ),
                          width: orientation == Orientation.portrait
                              ? 270.w
                              : 270,
                          height: orientation == Orientation.portrait
                              ? 152.h
                              : 152,
                          child: Stack(
                            children: [
                              Positioned(
                                left: orientation == Orientation.portrait
                                    ? 16.w
                                    : 16,
                                top: orientation == Orientation.portrait
                                    ? 16.h
                                    : 16,
                                child: SizedBox(
                                  width: orientation == Orientation.portrait
                                      ? 160.w
                                      : 160,
                                  child: Text(
                                    item.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize:
                                          orientation == Orientation.portrait
                                          ? 20.sp
                                          : 20,
                                      height: 28 / 20,
                                      letterSpacing: 0.38,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: orientation == Orientation.portrait
                                    ? 16.w
                                    : 16,
                                bottom: orientation == Orientation.portrait
                                    ? 12.h
                                    : 12,
                                child: Text(
                                  item.price,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize:
                                        orientation == Orientation.portrait
                                        ? 20.sp
                                        : 20,
                                    height: 28 / 20,
                                    letterSpacing: 0.38,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: orientation == Orientation.portrait
                                    ? ScreenUtil().setHeight(item.top)
                                    : item.top,
                                bottom: orientation == Orientation.portrait
                                    ? ScreenUtil().setHeight(item.bottom)
                                    : item.bottom,
                                left: orientation == Orientation.portrait
                                    ? ScreenUtil().setWidth(item.left)
                                    : item.left,
                                right: orientation == Orientation.portrait
                                    ? ScreenUtil().setWidth(item.right)
                                    : item.right,
                                child: Image.memory(
                                  fit: BoxFit.cover,
                                  base64Decode(item.image),
                                  height: orientation == Orientation.portrait
                                      ? ScreenUtil().setHeight(item.height)
                                      : item.height,
                                  width: orientation == Orientation.portrait
                                      ? ScreenUtil().setWidth(item.width)
                                      : item.width,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            Center(
              child: Container(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 15.h : 15,
                  top: orientation == Orientation.portrait ? 32.h : 32,
                ),
                child: Text(
                  'Каталог описаний',
                  style: TextStyle(
                    color: Color.fromRGBO(147, 147, 150, 1),
                    fontWeight: FontWeight.w600,
                    fontSize: orientation == Orientation.portrait ? 17.sp : 17,
                    height: 24 / 17,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 16.w : 16,
                bottom: orientation == Orientation.portrait ? 20.h : 20,
              ),
              width: orientation == Orientation.portrait ? 335.w : width * 0.7,
              child: Row(
                children: [
                  SizedBox(
                    width: orientation == Orientation.portrait ? 66.w : 66,
                    child: ChipButton(
                      status: sex == null
                          ? ChipButtonStatus.ON
                          : ChipButtonStatus.OFF,
                      text: 'Все',
                      onTap: () {
                        setState(() {
                          sex = null;
                        });
                        _update();
                      },
                    ),
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 16.w : 16,
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 120.w : 120,
                    child: ChipButton(
                      status: sex == 'женский'
                          ? ChipButtonStatus.ON
                          : ChipButtonStatus.OFF,
                      text: 'Женщинам',
                      onTap: () {
                        setState(() {
                          sex = 'женский';
                        });
                        _update();
                      },
                    ),
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 16.w : 16,
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 116.w : 116,
                    child: ChipButton(
                      status: sex == 'мужской'
                          ? ChipButtonStatus.ON
                          : ChipButtonStatus.OFF,
                      text: 'Мужчинам',
                      onTap: () {
                        setState(() {
                          sex = 'мужской';
                        });
                        _update();
                      },
                    ),
                  ),
                ],
              ),
            ),
            Center(
              child: SizedBox(
                width: orientation == Orientation.portrait ? 335.w : width * 0.7,
                height: orientation == Orientation.portrait ? 239.h : 239,
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, i) {
                    String name = products[i].name as String;
                    if (!name.toLowerCase().contains(_controllerSearch.text)) {
                      return SizedBox.shrink();
                    }
                    return Center(
                      child: Container(
                        margin: EdgeInsets.only(
                          bottom: orientation == Orientation.portrait ? 12.h : 12,
                        ),
                        child: CardPrimary(
                          name: products[i].name,
                          category: products[i].type,
                          price: products[i].price,
                          isAdded: products[i].isCart,
                          onTap: products[i].isCart
                              ? () async {
                                  print('CLICK');
                                  await _cartApi.deleteProductInCart(
                                    products[i].id,
                                  );
                                  await _update();
                                }
                              : () {
                                  _openSheet(products[i]);
                                },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Tabbar(
        activeIndex: 0,
        zeroCallback: () {
          Navigator.pushNamed(context, '/head');
        },
        oneCallback: () {
          Navigator.pushNamed(context, '/catalog');
        },
        twoCallback: () {
          Navigator.pushNamed(context, '/projects');
        },
        threeCallback: () {
          Navigator.pushNamed(context, '/profile');
        },
      ),
    );
  }
}
