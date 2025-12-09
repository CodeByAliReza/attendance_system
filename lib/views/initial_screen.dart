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
      final isCheckedIn = controller.isCheckingIn.value;

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.blue.shade600,
          title: const Text(
            'Attendance Portal',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Header Text
              Text(
                isCheckedIn
                    ? "Attendance session is active"
                    : "Welcome! Mark your attendance",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              // Employee Attendance Button
              _mainButton(
                label: 'Employee Attendance',
                icon: Icons.badge_outlined,
                onPressed: () {
                  if (isCheckedIn) {
                    Get.off(() => CheckOutScreen());
                  } else {
                    Get.off(() => CheckInEmployee());
                  }
                },
              ),
              const SizedBox(height: 16),

              // Self Attendance Button
              _mainButton(
                label: isCheckedIn ? 'Resume Attendance' : 'Mark Attendance',
                icon: Icons.timer_outlined,
                onPressed: () {
                  if (isCheckedIn) {
                    Get.off(() => CheckOutScreen());
                  } else {
                    Get.off(() => CheckInScreen());
                  }
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _mainButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 22),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade600,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
        ),
      ),
    );
  }
}
