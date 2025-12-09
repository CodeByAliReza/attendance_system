import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample/controllers/check_In_controller.dart';
import 'package:sample/views/check_in_employee.dart';
import 'package:sample/views/check_in_screen.dart';
import 'package:sample/views/check_out_screen.dart';

class InitialScreen extends StatelessWidget {
  InitialScreen({super.key});
  final controller = Get.put(CheckInController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final checkin = controller.isCheckingIn.value;
      debugPrint('InitialScreen: isCheckingIn = $checkin');

      return Scaffold(
        appBar: AppBar(title: Text('Initial Screen'), centerTitle: true),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (checkin) {
                    Get.off(() => CheckOutScreen());
                  } else {
                    Get.off(() => CheckInEmployee());
                  }
                },
                child: Text('Employee Attendance'),
              ),
            ),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (checkin) {
                    Get.off(() => CheckOutScreen());
                  } else {
                    Get.off(() => CheckInScreen());
                  }
                },
                child: Text(checkin ? 'Resume Attendance' : 'Mark Attendance'),
              ),
            ),
          ],
        ),
      );
    });
  }
}
