import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample/services/sp_storage.dart';
import 'package:sample/views/initial_screen.dart';
import 'views/check_in_screen.dart';
import 'views/check_out_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => SpStorage().init());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Attendance App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: InitialScreen(),

      getPages: [
        GetPage(name: '/initial', page: () => InitialScreen()),

        GetPage(name: '/checkin', page: () => CheckInScreen()),
        GetPage(name: '/checkout', page: () => CheckOutScreen()),
      ],
    );
  }
}
