import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:time_client_server/client.dart';
import 'package:time_head/pages/cart.dart';
import 'package:time_head/pages/catalog.dart';
import 'package:time_head/pages/create_password.dart';
import 'package:time_head/pages/create_project.dart';
import 'package:time_head/pages/head.dart';
import 'package:time_head/pages/password.dart';
import 'package:time_head/pages/entrance.dart';
import 'package:time_head/pages/profile.dart';
import 'package:time_head/pages/projects.dart';
import 'package:time_head/pages/register.dart';
import 'package:time_head/pages/splash.dart';
import 'package:time_head/storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final Client client = Client();
  String? token = await Storage.read('token');
  if (token != null) {
    client.setToken(token);
  }
  runApp(
    Provider(
      create: (context) => client,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return MaterialApp(
            onGenerateRoute: (settings) {
              switch (settings.name) {
                case '/':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Splash(),
                  );
                case '/profile':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Profile(),
                  );
                case '/catalog':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Catalog(),
                  );
                case '/entrance':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Entrance(),
                  );
                case '/password':
                  Map args = settings.arguments as Map;
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Password(isNew: args['isNew']),
                  );
                case '/register':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Register(),
                  );
                case '/create_password':
                  Map args = settings.arguments as Map;
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => CreatePassword(
                      name: args['name'],
                      lastName: args['lastName'],
                      surname: args['surname'],
                      date: args['date'],
                      sex: args['sex'],
                      email: args['email'],
                    ),
                    transitionDuration: Duration.zero,
                  );
                case '/cart':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Cart(),
                    transitionDuration: Duration.zero,
                  );
                case '/head':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Head(),
                    transitionDuration: Duration.zero,
                  );
                case '/projects':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => Projects(),
                    transitionDuration: Duration.zero,
                  );
                case '/create_project':
                  return PageRouteBuilder(
                    pageBuilder: (_, __, ___) => CreateProject(),
                    transitionDuration: Duration.zero,
                  );
              }
            },
          );
        },
      ),
    ),
  );
}
