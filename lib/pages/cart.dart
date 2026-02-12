import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/cart_api.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  late final _client;
  late final _cartApi;

  List _products = [];
  double _fullPrice = 0;

  Future<void> _update() async {
    final response = await _cartApi.getCart();
    setState(() {
      _products = response.productsInCart;
      _fullPrice = response.fullPrice;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _client = Provider.of<Client>(context, listen: false);
    _cartApi = CartApi(_client);
    _update();
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 60.h : 60,
                bottom: orientation == Orientation.portrait ? 32.h : 32,
              ),
              width: orientation == Orientation.portrait ? 335.w : width * 0.7,
              child: HeaderDown(
                text: 'Корзина',
                dropCallback: () async {
                  await _cartApi.clearCart();
                  _update();
                },
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: orientation == Orientation.portrait ? 335.w : width * 0.7,
              height: orientation == Orientation.portrait ? 516.h : 516,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _products.length + 1,
                itemBuilder: (context, i) {
                  if (i == _products.length) {
                    return SizedBox(
                      width: orientation == Orientation.portrait
                          ? 335.w
                          : width * 0.7,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Сумма',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: orientation == Orientation.portrait
                                  ? 20.sp
                                  : 20,
                              height: 28 / 20,
                              letterSpacing: 0.38,
                            ),
                          ),
                          Text(
                            '$_fullPrice ₽',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: orientation == Orientation.portrait
                                  ? 20.sp
                                  : 20,
                              height: 28 / 20,
                              letterSpacing: 0.38,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return Container(
                    margin: EdgeInsets.only(
                      bottom: orientation == Orientation.portrait ? 32.h : 32,
                    ),
                    child: CardCart(
                      name: _products[i].name,
                      closeCallback: () async {
                        await _cartApi.deleteProduct(_products[i].productId);
                        await _update();
                      },
                      price: _products[i].price,
                      count: _products[i].count,
                      minusIsActive: _products[i].count > 1,
                      minusCallback: _products[i].count > 1
                          ? () async {
                              await _cartApi.minusProduct(
                                _products[i].productId,
                              );
                              await _update();
                            }
                          : () {},
                      plusCallback: () async {
                        await _cartApi.plusProduct(_products[i].productId);
                        await _update();
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(
            width: width,
            height: orientation == Orientation.portrait ? 120.h : 120,
            child: Center(
              child: BigButton(
                color: _fullPrice != 0
                    ? BigButtonColor.blue
                    : BigButtonColor.gray,
                onTap: _fullPrice != 0 ? () {} : () {},
                text: 'Перейти к оформлению',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
