import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:time_head/storage.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  Future<void> _init() async {
    final token = await Storage.read('token');
    await Future.delayed(Duration(seconds: 1));
    if (token == null) {
      Navigator.pushNamed(context, '/entrance');
    } else {
      Navigator.pushNamed(
        context,
        '/password',
        arguments: {'isNew': false},
      );
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _init();
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    ScreenUtil.init(context, designSize: const Size(375, 812));
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(161, 202, 255, 1),
                  Color.fromRGBO(77, 156, 255, 1),
                  Color.fromRGBO(161, 202, 255, 1),
                ],
                stops: const [0, 0.4896, 1.0],
                transform: GradientRotation(167.96 * (pi / 180)),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(116, 200, 228, 1),
                  Color.fromRGBO(115, 213, 188, 1),
                  Color.fromRGBO(116, 200, 228, 1),
                ],
                stops: [0, 0.50, 1.0],
                transform: GradientRotation(180 * (pi / 180)),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: const [
                  Color.fromRGBO(98, 105, 240, 0.05),
                  Color.fromRGBO(55, 64, 245, 0.65),
                  Color.fromRGBO(34, 84, 245, 1),
                  Color.fromRGBO(55, 64, 245, 0.65),
                  Color.fromRGBO(98, 105, 240, 0.05),
                ],
                stops: const [0.0, 0.2917, 0.5, 0.7135, 1.0],
                transform: GradientRotation(180 * (pi / 180)),
              ),
            ),
          ),
          Center(
            child: Text(
              'Matule',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w400,
                fontSize: orientation == Orientation.portrait ? 40.sp : 40,
                height: 64 / 40,
                letterSpacing: 1.04,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
