import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/user_api.dart';
import 'package:time_client_server/presentation/entrance/entrance_request.dart';
import 'package:time_head/storage.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:email_validator/email_validator.dart';

class Entrance extends StatefulWidget {
  const Entrance({super.key});

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance> {
  final _controllerEmail = TextEditingController();
  final _controllerPassword = TextEditingController();
  late final _client;
  late final _userApi;
  String? _startErrorEmail;
  bool _isCheck = false;

  void _check() {
    setState(() {
      _isCheck =
          EmailValidator.validate(_controllerEmail.text) &&
          _controllerPassword.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _client = Provider.of<Client>(context, listen: false);
    _userApi = UserApi(_client);
    _controllerEmail.addListener(() {
      _check();
      if (!EmailValidator.validate(_controllerEmail.text)) {
        setState(() {
          _startErrorEmail = 'Введите коректный email';
        });
      } else {
        setState(() {
          _startErrorEmail = null;
        });
      }
    });
    _controllerPassword.addListener(() {
      _check();
    });
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));
    Orientation orientation = MediaQuery.of(context).orientation;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height:
                  (orientation == Orientation.portrait ? 103.h : 103) -
                  MediaQuery.of(context).padding.top,
            ),
            Center(
              child: SizedBox(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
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
                      'Добро пожаловать!',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: orientation == Orientation.portrait
                            ? 24.sp
                            : 24,
                        height: 28 / 24,
                        letterSpacing: 0.33,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 23.h : 23),
            Center(
              child: SizedBox(
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Text(
                  'Войдите, чтобы пользоваться функциями приложения',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    letterSpacing: 0,
                    height: 20 / 15,
                  ),
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 64.h : 64),
            Input(
              title: 'Вход по E-mail',
              errorText: 'Введите email',
              hintText: 'email',
              controller: _controllerEmail,
              inputType: InputTypeCustom.text,
              startError: _startErrorEmail,
            ),
            SizedBox(height: orientation == Orientation.portrait ? 14.h : 14),
            Input(
              title: 'Пароль',
              errorText: 'Введите пароль',
              hintText: 'Пароль',
              controller: _controllerPassword,
              inputType: InputTypeCustom.password,
            ),
            SizedBox(height: orientation == Orientation.portrait ? 14.h : 14),
            Center(
              child: BigButton(
                color: _isCheck ? BigButtonColor.blue : BigButtonColor.gray,
                text: 'Войти',
                onTap: _isCheck
                    ? () async {
                        try {
                          final request = EntranceRequest(
                            email: _controllerEmail.text,
                            password: _controllerPassword.text,
                          );
                          final response = await _userApi.entrance(request);
                          Storage.write('token', response.token);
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
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 15.h : 15),
            Center(
              child: GestureDetector(
                child: Text(
                  'Зарегистрироваться',
                  style: TextStyle(
                    color: Color.fromRGBO(32, 116, 242, 1),
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    height: 20 / 15,
                    letterSpacing: 0,
                  ),
                ),
                onTap: (){
                  Navigator.pushNamed(context, '/register');
                },
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 59.h : 59),
            Center(
              child: Text(
                'Или войдите с помощью',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                  color: Color.fromRGBO(147, 147, 150, 1),
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 16.h : 16),
            Center(child: LogInButton(isVk: true, onTap: () {})),
            SizedBox(height: orientation == Orientation.portrait ? 16.h : 16),
            Center(child: LogInButton(isVk: false, onTap: () {})),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
          ],
        ),
      ),
    );
  }
}
