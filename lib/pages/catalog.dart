import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/product_api.dart';
import 'package:time_client_server/data/cart_api.dart';
import 'package:time_client_server/presentation/product/product_response.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:time_ui_kit/widgets/buttons/cart_button.dart';

class Catalog extends StatefulWidget {
  const Catalog({super.key});

  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  late Client _client;
  late ProductApi _productApi;
  late CartApi _cartApi;

  final _controller = TextEditingController();
  double _fullPrice = 0;
  String? sex = null;

  Future<void> _update() async {
    final response = await _productApi.getProduct(type: sex);
    setState(() {
      products = response;
    });
    final response2 = await _cartApi.getCart();
    setState(() {
      _fullPrice = response2.fullPrice;
    });
  }

  Future<void> _init() async {
    await _update();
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _client = Provider.of<Client>(context, listen: false);
    _productApi = ProductApi(_client);
    _cartApi = CartApi(_client);
    _controller.addListener((){
      setState(() {
      });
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
                margin: EdgeInsets.only(
                  top:
                      (orientation == Orientation.portrait ? 72.h : 72) -
                      MediaQuery.of(context).padding.top,
                  bottom: orientation == Orientation.portrait ? 32.h : 32,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Search(controller: _controller)),
                    SizedBox(
                      width: orientation == Orientation.portrait ? 38.w : 38,
                    ),
                    SvgPicture.asset(
                      'icons/user-icon.svg',
                      height: orientation == Orientation.portrait ? 32.h : 32,
                      width: orientation == Orientation.portrait ? 32.w : 32,
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  left: orientation == Orientation.portrait ? 20.w : 20,
                  bottom: orientation == Orientation.portrait ? 20.h : 20,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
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
                        status: sex == 'женский' ? ChipButtonStatus.ON : ChipButtonStatus.OFF,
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
                        status: sex == 'мужской' ? ChipButtonStatus.ON : ChipButtonStatus.OFF,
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
            ),
            Center(
              child: SizedBox(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                height: orientation == Orientation.portrait ? 384.h : 384,
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, i) {
                    String name = products[i].name as String;
                    if (!name.toLowerCase().contains(_controller.text)){
                      return SizedBox.shrink();
                    }
                    return Center(
                      child: Container(
                        margin: EdgeInsets.only(
                          bottom: orientation == Orientation.portrait
                              ? 12.h
                              : 12,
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
            if (_fullPrice != 0)
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: orientation == Orientation.portrait ? 120.h : 120,
                child: Center(
                  child: CartButton(price: _fullPrice, onTap: () async {
                    await Navigator.pushNamed(context, '/cart');
                    await _update();
                  }),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: Tabbar(
        activeIndex: 1,
        zeroCallback: (){
          Navigator.pushNamed(context, '/head');
        },
        oneCallback: (){
          Navigator.pushNamed(context, '/catalog');
        },
        twoCallback: (){
          Navigator.pushNamed(context, '/projects');
        },
        threeCallback: (){
          Navigator.pushNamed(context, '/profile');
        },
      ),
    );
  }
}
