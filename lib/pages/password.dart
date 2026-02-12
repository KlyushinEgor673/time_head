import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:time_head/storage.dart';
import 'package:time_ui_kit/time_ui_kit.dart';

class Password extends StatefulWidget {
  const Password({super.key, required this.isNew});

  final bool isNew;

  @override
  State<Password> createState() => _PasswordState();
}

class _PasswordState extends State<Password> {
  final _controller = TextEditingController();
  final List<bool> _listMiniCircles = [false, false, false, false];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener(() async {
      print(_controller.text.length);
      for (int i = 0; i < 4; ++i) {
        if (i < _controller.text.length) {
          setState(() {
            _listMiniCircles[i] = true;
          });
        } else {
          setState(() {
            _listMiniCircles[i] = false;
          });
        }
      }
      if (_controller.text.length == 4 && widget.isNew) {
        await Storage.write('password', _controller.text);
        Navigator.pushNamed(context, '/profile');
      } else if (_controller.text.length == 4 && !widget.isNew) {
        String? value = await Storage.read('password');
        if (value == _controller.text) {
          Navigator.pushNamed(context, '/profile');
        } else {
          for (int i = 0; i < 4; ++i) {
            setState(() {
              _listMiniCircles[i] = false;
            });
          }
          setState(() {
            _controller.text = '';
          });
          showDialog(
            context: context,
            builder: (context) => Align(
              alignment: Alignment.topCenter,
              child: SnackBarCustom(
                text: 'Неврный пароль',
                closeCallback: () {
                  Navigator.pop(context);
                },
              ),
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    ScreenUtil.init(context, designSize: const Size(375, 812));
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            margin: EdgeInsets.only(
              top: orientation == Orientation.portrait ? 144.h : 144,
              bottom: widget.isNew
                  ? orientation == Orientation.portrait
                        ? 16.h
                        : 16
                  : orientation == Orientation.portrait
                  ? 92.h
                  : 92,
              left: 0,
              right: 0,
            ),
            child: Center(
              child: Text(
                widget.isNew ? 'Создайте пароль' : 'Вход',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: orientation == Orientation.portrait ? 24.sp : 24,
                  height: 28 / 24,
                  letterSpacing: 0.33,
                ),
              ),
            ),
          ),
          if (widget.isNew)
            Container(
              margin: EdgeInsets.only(
                bottom: orientation == Orientation.portrait ? 56.h : 56,
              ),
              child: Center(
                child: Text(
                  'Для защиты ваших персональных данных',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    height: 20 / 15,
                    letterSpacing: 0,
                    color: Color.fromRGBO(147, 147, 150, 1),
                  ),
                ),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MiniCircle(isActive: _listMiniCircles[0]),
              SizedBox(width: orientation == Orientation.portrait ? 12.w : 12),
              MiniCircle(isActive: _listMiniCircles[1]),
              SizedBox(width: orientation == Orientation.portrait ? 12.w : 12),
              MiniCircle(isActive: _listMiniCircles[2]),
              SizedBox(width: orientation == Orientation.portrait ? 12.w : 12),
              MiniCircle(isActive: _listMiniCircles[3]),
            ],
          ),
          SizedBox(height: orientation == Orientation.portrait ? 60.h : 60),
          Column(
            spacing: orientation == Orientation.portrait ? 24.h : 24,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: orientation == Orientation.portrait ? 24.w : 24,
                children: [
                  BigCircle(
                    number: 1,
                    onTap: () {
                      _controller.text += '1';
                    },
                  ),
                  BigCircle(
                    number: 2,
                    onTap: () {
                      _controller.text += '2';
                    },
                  ),
                  BigCircle(
                    number: 3,
                    onTap: () {
                      _controller.text += '3';
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: orientation == Orientation.portrait ? 24.w : 24,
                children: [
                  BigCircle(
                    number: 4,
                    onTap: () {
                      _controller.text += '4';
                    },
                  ),
                  BigCircle(
                    number: 5,
                    onTap: () {
                      _controller.text += '5';
                    },
                  ),
                  BigCircle(
                    number: 6,
                    onTap: () {
                      _controller.text += '6';
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: orientation == Orientation.portrait ? 24.w : 24,
                children: [
                  BigCircle(
                    number: 7,
                    onTap: () {
                      _controller.text += '7';
                    },
                  ),
                  BigCircle(
                    number: 8,
                    onTap: () {
                      _controller.text += '8';
                    },
                  ),
                  BigCircle(
                    number: 9,
                    onTap: () {
                      _controller.text += '9';
                    },
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'icons/del.svg',
                height: orientation == Orientation.portrait ? 24.h : 24,
                width: orientation == Orientation.portrait ? 35.w : 35,
                color: Colors.transparent,
              ),
              SizedBox(width: orientation == Orientation.portrait ? 46.w : 46),
              BigCircle(
                number: 0,
                onTap: () {
                  _controller.text += '0';
                },
              ),
              SizedBox(width: orientation == Orientation.portrait ? 46.w : 46),
              GestureDetector(
                child: SvgPicture.asset(
                  'icons/del.svg',
                  height: orientation == Orientation.portrait ? 24.h : 24,
                  width: orientation == Orientation.portrait ? 35.w : 35,
                ),
                onTap: () {
                  _controller.text = _controller.text.substring(
                    0,
                    _controller.text.length - 1,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
