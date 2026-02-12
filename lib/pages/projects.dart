import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_client_server/data/project_api.dart';
import 'package:time_ui_kit/time_ui_kit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Projects extends StatefulWidget {
  const Projects({super.key});

  @override
  State<Projects> createState() => _ProjectsState();
}

class _ProjectsState extends State<Projects> {
  List _projects = [];
  late Client _client;
  late ProjectApi _projectApi;

  Future<void> _init() async {
    final response = await _projectApi.get();
    setState(() {
      _projects = response;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _client = Provider.of(context, listen: false);
    _projectApi = ProjectApi(_client);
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
            Container(
              margin: EdgeInsets.only(
                top:
                    (orientation == Orientation.portrait ? 74.h : 74) -
                    MediaQuery.of(context).padding.top,
              ),
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      left: orientation == Orientation.portrait ? 26.w : 26,
                    ),
                    child: SvgPicture.asset(
                      'icons/plus.svg',
                      package: 'time_ui_kit',
                      height: orientation == Orientation.portrait ? 20.h : 20,
                      width: orientation == Orientation.portrait ? 20.w : 20,
                      color: Colors.transparent,
                    ),
                  ),
                  Text(
                    'Проекты',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: orientation == Orientation.portrait
                          ? 20.sp
                          : 20,
                      height: 28 / 20,
                      letterSpacing: 0.38,
                    ),
                  ),
                  GestureDetector(
                    child: Container(
                      margin: EdgeInsets.only(
                        right: orientation == Orientation.portrait ? 26.w : 26,
                      ),
                      child: GestureDetector(
                        child: SvgPicture.asset(
                          'icons/plus.svg',
                          package: 'time_ui_kit',
                          height: orientation == Orientation.portrait ? 20.h : 20,
                          width: orientation == Orientation.portrait ? 20.w : 20,
                          color: Color.fromRGBO(184, 193, 204, 1),
                        ),
                        onTap: (){
                          Navigator.pushNamed(context, '/create_project');
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: orientation == Orientation.portrait ? 36.h : 36),
            Center(
              child: SizedBox(
                width: orientation == Orientation.portrait ? 335.w : width * 0.7,
                height: orientation == Orientation.portrait ? 590.h : 590,
                child: ListView.builder(
                  itemCount: _projects.length,
                  itemBuilder: (context, i) {
                    return Container(
                      margin: EdgeInsets.only(
                        bottom: orientation == Orientation.portrait ? 12.h : 12,
                      ),
                      child: CardProject(
                        name: _projects[i].name,
                        lastDays: _projects[i].lastDays,
                        onTap: () {},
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
