import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/user_api.dart';
import 'package:time_head/storage.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:time_ui_kit/widgets/tabbar.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String _name = '';
  String _email = '';

  late Client _client;
  late UserApi _userApi;
  bool _isActiveToggle = false;

  Future<void> _init() async {
    _client = Provider.of<Client>(context, listen: false);
    _userApi = UserApi(_client);

    final resposne = await _userApi.getProfile();
    setState(() {
      _name = resposne.name;
      _email = resposne.email;
    });

    final value = await Storage.read('notification');
    setState(() {
      _isActiveToggle = value == null ? false : true;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _init();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));
    final orientation = MediaQuery.of(context).orientation;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 20.w : 20,
                top: (orientation == Orientation.portrait ? 76.h : 76) - MediaQuery.of(context).padding.top,
              ),
              child: Text(
                _name,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: orientation == Orientation.portrait ? 24.sp : 24,
                  height: 28 / 24,
                  letterSpacing: 0.33,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 20.w : 20,
                top: orientation == Orientation.portrait ? 8.h : 8,
              ),
              child: Text(
                _email,
                style: TextStyle(
                  color: Color.fromRGBO(147, 147, 150, 1),
                  fontWeight: FontWeight.w400,
                  fontSize: orientation == Orientation.portrait ? 16.sp : 16,
                  height: 20 / 16,
                  letterSpacing: -0.32,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 20.w : 20,
                top: orientation == Orientation.portrait ? 24.h : 24,
              ),
              width: orientation == Orientation.portrait ? 335.w : 335,
              height: orientation == Orientation.portrait ? 64.h : 64,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/orders.png',
                    width: orientation == Orientation.portrait ? 32.w : 32,
                    height: orientation == Orientation.portrait ? 32.h : 32,
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 20.w : 20,
                  ),
                  Text(
                    'Мои заказы',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: orientation == Orientation.portrait ? 17.sp : 17,
                      height: 24 / 17,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              width: orientation == Orientation.portrait ? 335.w : 335,
              height: orientation == Orientation.portrait ? 64.h : 64,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/settings.png',
                    width: orientation == Orientation.portrait ? 32.w : 32,
                    height: orientation == Orientation.portrait ? 32.h : 32,
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 20.w : 20,
                  ),
                  Text(
                    'Уведомления',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: orientation == Orientation.portrait ? 17.sp : 17,
                      height: 24 / 17,
                      letterSpacing: 0,
                    ),
                  ),
                  SizedBox(
                    width: orientation == Orientation.portrait ? 112.w : 112,
                  ),
                  ToggleController(
                    isActive: _isActiveToggle,
                    onTap: () async {
                      setState(() {
                        _isActiveToggle = !_isActiveToggle;
                      });
                      if (_isActiveToggle) {
                        await Storage.write('notification', 'yes');
                      } else {
                        await Storage.delete('notification');
                      }
                    },
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 176.h : 50,
              ),
              child: Center(
                child: Text(
                  'Политика конфиденциальности',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    height: 20 / 15,
                    letterSpacing: 0,
                    color: Color.fromRGBO(147, 147, 150, 1),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 24.h : 24,
              ),
              child: Center(
                child: Text(
                  'Политика конфиденциальности',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                    height: 20 / 15,
                    letterSpacing: 0,
                    color: Color.fromRGBO(147, 147, 150, 1),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 24.h : 24,
              ),
              child: Center(
                child: GestureDetector(
                  child: Text(
                    'Выход',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: orientation == Orientation.portrait ? 15.sp : 15,
                      height: 20 / 15,
                      letterSpacing: 0,
                      color: Color.fromRGBO(253, 53, 53, 1),
                    ),
                  ),
                  onTap: () async{
                    await Storage.delete('token');
                    Navigator.pushNamed(context, '/entrance');
                  },
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24,)
          ],
        ),
      ),
      bottomNavigationBar: Tabbar(
        activeIndex: 3,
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
