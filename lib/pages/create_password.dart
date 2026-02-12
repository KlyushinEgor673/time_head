import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/user_api.dart';
import 'package:time_client_server/presentation/register/register_request.dart';
import 'package:time_ui_kit/time_ui_kit.dart';

class CreatePassword extends StatefulWidget {
  const CreatePassword({
    super.key,
    required this.name,
    required this.lastName,
    required this.surname,
    required this.date,
    required this.sex,
    required this.email,
  });

  final String name;
  final String lastName;
  final String surname;
  final DateTime date;
  final String sex;
  final String email;

  @override
  State<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  final _controllerPassword = TextEditingController();
  final _controllerPasswordRepeat = TextEditingController();

  bool _isCheck = false;

  void _check() {
    print(_controllerPassword.text.isNotEmpty);
    print(_controllerPasswordRepeat.text.isNotEmpty);
    print(_controllerPassword.text == _controllerPasswordRepeat.text);
    if (_controllerPassword.text.isNotEmpty &&
        _controllerPasswordRepeat.text.isNotEmpty &&
        _controllerPassword.text == _controllerPasswordRepeat.text) {
      setState(() {
        _isCheck = true;
      });
    } else {
      setState(() {
        _isCheck = false;
      });
    }
  }

  late final _client;
  late final _userApi;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controllerPassword.addListener(() => _check());
    _controllerPasswordRepeat.addListener(() => _check());
    _client = Provider.of<Client>(context, listen: false);
    _userApi = UserApi(_client);
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));
    final orientation = MediaQuery.of(context).orientation;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          children: [
            Container(
              margin: EdgeInsets.only(
                top:
                    (orientation == Orientation.portrait ? 105.h : 105) -
                    MediaQuery.of(context).padding.top,
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              child: Row(
                children: [
                  Image.asset(
                    'images/hand.png',
                    height: orientation == Orientation.portrait ? 32.h : 32,
                    width: orientation == Orientation.portrait ? 32.w : 32,
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 16.w : 16,
                  ),
                  Text(
                    'Создание пароля',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: orientation == Orientation.portrait
                          ? 24.sp
                          : 24,
                      height: 28 / 14,
                      letterSpacing: 0.33,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 23.h : 23,
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              child: Text(
                'Введите новый пароль',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                  height: 20 / 15,
                  letterSpacing: 0,
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 90.h : 90),
            Center(
              child: Input(
                errorText: 'Введите пароль',
                hintText: '',
                controller: _controllerPassword,
                inputType: InputTypeCustom.password,
                title: 'Новый пароль',
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 12.h : 12),
            Center(
              child: Input(
                errorText: 'Повторите пароль',
                hintText: '',
                controller: _controllerPasswordRepeat,
                inputType: InputTypeCustom.password,
                title: 'Повторите пароль',
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 12.h : 12),
            Center(
              child: BigButton(
                color: _isCheck
                    ? BigButtonColor.blue
                    : BigButtonColor.lightBlue,
                onTap: _isCheck
                    ? () async {
                        try {
                          final request = RegisterRequest(
                            name: widget.name,
                            lastName: widget.lastName,
                            surname: widget.surname,
                            date: widget.date.toString(),
                            sex: widget.sex,
                            email: widget.email,
                            password: _controllerPassword.text,
                          );
                          await _userApi.register(request);
                          Navigator.pushNamed(
                            context,
                            '/password',
                            arguments: {'isNew': true},
                          );
                        } catch (e) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              String text = e.toString().substring(11);
                              return Align(
                                alignment: Alignment.topCenter,
                                child: SnackBarCustom(
                                  text: text,
                                  closeCallback: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              );
                            },
                          );
                        }
                      }
                    : () {},
                text: 'Сохранить',
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
          ],
        ),
      ),
    );
  }
}
