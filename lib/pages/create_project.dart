import 'package:flutter/material.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:time_ui_kit/widgets/input.dart';
import 'package:time_ui_kit/widgets/tabbar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateProject extends StatefulWidget {
  const CreateProject({super.key});

  @override
  State<CreateProject> createState() => _CreateProjectState();
}

class _CreateProjectState extends State<CreateProject> {
  String? _type;
  void _changeType(String newValue){
    _type = newValue;
  }
  String? _who;
  void _changeWho(String newValue){
    _who = newValue;
  }
  final _controllerName = TextEditingController();
  final _controllerStartDate = TextEditingController();
  final _controllerEndDate = TextEditingController();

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
            Container(
              margin: EdgeInsets.only(
                top:
                    (orientation == Orientation.portrait ? 74.h : 74) -
                    MediaQuery.of(context).padding.top,
                bottom: orientation == Orientation.portrait ? 31.h : 31,
              ),
              child: Center(
                child: Text(
                  'Создать проект',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: orientation == Orientation.portrait ? 20.sp : 20,
                    height: 28 / 20,
                    letterSpacing: 0.38,
                  ),
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Тип', style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: orientation == Orientation.portrait ? 14.sp : 14,
                      height: 20 / 14,
                      letterSpacing: 0,
                      color: Color.fromRGBO(126, 126, 154, 1)
                    ),),
                    SizedBox(
                      height: orientation == Orientation.portrait ? 4.h : 4,
                    ),
                    Select(
                      items: [],
                      title: 'Выберите тип',
                      changeValue: _changeType,
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Input(
                  errorText: 'Заполните имя',
                  hintText: 'Введите имя',
                  controller: _controllerName,
                  inputType: InputTypeCustom.text,
                  title: 'Название проекта',
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Input(
                  errorText: 'Заполните дату начала',
                  hintText: '--.--.----',
                  controller: _controllerStartDate,
                  inputType: InputTypeCustom.date,
                  title: 'Дата начала',
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Input(
                  errorText: 'Заполните дату окончания',
                  hintText: '--.--.----',
                  controller: _controllerEndDate,
                  inputType: InputTypeCustom.date,
                  title: 'Дата окончания',
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Кому', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: orientation == Orientation.portrait ? 14.sp : 14,
                        height: 20 / 14,
                        letterSpacing: 0,
                        color: Color.fromRGBO(126, 126, 154, 1)
                    ),),
                    SizedBox(
                      height: orientation == Orientation.portrait ? 4.h : 4,
                    ),
                    Select(
                      items: [],
                      title: 'Выберите кому',
                      changeValue: _changeWho,
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: orientation == Orientation.portrait ? 16.h : 16,
                ),
                width: orientation == Orientation.portrait
                    ? 335.w
                    : width * 0.7,
                child: Input(
                  errorText: 'Заполните дату окончания',
                  hintText: '--.--.----',
                  controller: _controllerEndDate,
                  inputType: InputTypeCustom.date,
                  title: 'Источник описания',
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Tabbar(
        activeIndex: 2,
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
