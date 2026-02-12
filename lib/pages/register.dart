import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:time_ui_kit/time_ui_kit.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _controllerName = TextEditingController();
  final _controllerLastName = TextEditingController();
  final _controllerSurname = TextEditingController();
  final _controllerBirthday = TextEditingController();
  final _controllerEmail = TextEditingController();

  String? _startErrorDate;
  String? _startErrorEmail;

  bool _checkDate(String date) {
    try {
      List<String> listDate = date.split('.');
      int day = int.parse(listDate[0]);
      int month = int.parse(listDate[1]);
      int year = int.parse(listDate[2]);
      DateTime dateTime = DateTime(year, month, day);
      if (dateTime.year == year &&
          dateTime.month == month &&
          dateTime.day == day) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  String? sex;

  void _changeSex(String newValue) {
    sex = newValue;
    _check();
  }

  bool _isCheck = false;

  void _check() {
    if (_controllerName.text.isEmpty ||
        _controllerLastName.text.isEmpty ||
        _controllerSurname.text.isEmpty ||
        !_checkDate(_controllerBirthday.text) ||
        sex == null ||
        !EmailValidator.validate(_controllerEmail.text)) {
      setState(() {
        _isCheck = false;
      });
    } else {
      setState(() {
        _isCheck = true;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controllerName.addListener(() => _check());
    _controllerLastName.addListener(() => _check());
    _controllerSurname.addListener(() => _check());
    _controllerBirthday.addListener((){
      final isDate = _checkDate(_controllerBirthday.text);
      if (isDate){
        setState(() {
          _startErrorDate = null;
        });
        _check();
      } else {
        setState(() {
          _startErrorDate = 'Введите коректную дату';
        });
      }
    });
    _controllerEmail.addListener(() {
      if (EmailValidator.validate(_controllerEmail.text)){
        setState(() {
          _startErrorEmail = null;
        });
      } else {
        setState(() {
          _startErrorEmail = 'Введите коректную почту';
        });
      }
      _check();
    });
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
                    (orientation == Orientation.portrait ? 76.h : 76) -
                    MediaQuery.of(context).padding.top,
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              child: Text(
                'Создание Профиля',
                style: TextStyle(
                  fontSize: orientation == Orientation.portrait ? 24.sp : 24,
                  fontWeight: FontWeight.w700,
                  height: 28 / 24,
                  letterSpacing: 0.33,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: orientation == Orientation.portrait ? 44.h : 44,
                left: orientation == Orientation.portrait ? 20.w : 20,
              ),
              child: Text(
                'Без профиля вы не сможете создавать проекты.',
                style: TextStyle(
                  color: Color.fromRGBO(147, 147, 150, 1),
                  fontWeight: FontWeight.w400,
                  fontSize: orientation == Orientation.portrait ? 14.sp : 14,
                  height: 20 / 14,
                  letterSpacing: 0,
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  top: orientation == Orientation.portrait ? 8.h : 8,
                  left: 0,
                  right: 0,
                ),
                width: orientation == Orientation.portrait ? 335.w : 335,
                child: Text(
                  'В профиле будут храниться результаты проектов и ваши описания.',
                  style: TextStyle(
                    color: Color.fromRGBO(147, 147, 150, 1),
                    fontWeight: FontWeight.w400,
                    fontSize: orientation == Orientation.portrait ? 14.sp : 14,
                    height: 20 / 14,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 32.h : 32),
            Center(
              child: Input(
                errorText: 'Ведите имя',
                hintText: 'Имя',
                controller: _controllerName,
                inputType: InputTypeCustom.text,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
            Center(
              child: Input(
                errorText: 'Введите отчетсво',
                hintText: 'Отчество',
                controller: _controllerLastName,
                inputType: InputTypeCustom.text,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
            Center(
              child: Input(
                errorText: 'Введите фамилию',
                hintText: 'Фамилия',
                controller: _controllerSurname,
                inputType: InputTypeCustom.text,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
            Center(
              child: Input(
                errorText: 'Введите дату рождения',
                hintText: 'Дата рождения',
                controller: _controllerBirthday,
                inputType: InputTypeCustom.date,
                startError: _startErrorDate,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
            Center(
              child: Select(
                items: ['Мужской', 'Женский'],
                title: 'Пол',
                changeValue: _changeSex,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
            Center(
              child: Input(
                errorText: 'Введите почту',
                hintText: 'Почта',
                controller: _controllerEmail,
                inputType: InputTypeCustom.text,
                startError: _startErrorEmail,
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 68.h : 68),
            Center(
              child: BigButton(
                color: _isCheck ? BigButtonColor.blue : BigButtonColor.gray,
                onTap: _isCheck ? () {
                  List<String> listDate = _controllerBirthday.text.split('.');
                  int day = int.parse(listDate[0]);
                  int month = int.parse(listDate[1]);
                  int year = int.parse(listDate[2]);
                  DateTime dateTime = DateTime(year, month, day);
                  Navigator.pushNamed(context, '/create_password', arguments: {
                    'name': _controllerName.text,
                    'lastName': _controllerLastName.text,
                    'surname': _controllerSurname.text,
                    'date': dateTime,
                    'sex': sex,
                    'email': _controllerEmail.text
                  });
                } : (){},
                text: 'Далее',
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 24.h : 24),
          ],
        ),
      ),
    );
  }
}
