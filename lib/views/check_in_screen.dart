import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sample/controllers/check_In_controller.dart';
import 'package:sample/views/initial_screen.dart';

class CheckInScreen extends StatelessWidget {
  final controller = Get.put(CheckInController());

  CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Check In'),
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.to(InitialScreen()),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // // Dropdowns
              // Row(
              //   children: [
              //     Expanded(
              //       child: Obx(
              //         () => _buildDropdown(
              //           hint: "Project",
              //           value: controller.selectedProject.value,
              //           items: controller.projects,
              //           onChanged: controller.onProjectChanged,
              //         ),
              //       ),
              //     ),
              //     SizedBox(width: 12),
              //     Expanded(
              //       child: Obx(
              //         () => _buildDropdown(
              //           hint: "Activity",
              //           value: controller.selectedActivity.value,
              //           items: controller.activities,
              //           onChanged: controller.onActivityChanged,
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: 12),
              // Obx(
              //   () => _buildDropdown(
              //     hint: "Submit for",
              //     value: controller.selectedSubmittedFor.value,
              //     items: controller.submittedForOptions,
              //     onChanged: controller.onSubmittedForChanged,
              //   ),
              // ),
              // SizedBox(height: 12),
              Container(
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset('asset/location.jpg', fit: BoxFit.fill),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    final now = controller.currentTime.value;
                    final timeFormatter = DateFormat('hh : mm a');
                    final formattedTime = timeFormatter.format(now);

                    return Text(
                      formattedTime,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }),
                ],
              ),
              SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(
                    () => Text(
                      DateFormat(
                        'EEEE MMMM yyyy',
                      ).format(controller.currentTime.value),
                      style: TextStyle(fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              Spacer(),
              // Check In Button
              Center(child: _pulseBtn(onTap: controller.checkIn)),

              Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: TextStyle(fontSize: 14)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _pulseBtn({required VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF0260FF).withValues(alpha: 0.3),
                width: 2,
              ),
            ),
          ),
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF0260FF).withValues(alpha: 0.3),
                width: 2,
              ),
            ),
          ),
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF0260FF).withValues(alpha: 0.3),
                width: 2,
              ),
            ),
          ),

          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              color: const Color(0xFF006AFF),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF0260FF).withValues(alpha: 0.3),
                  blurRadius: 25,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(Icons.touch_app_rounded, color: Colors.white, size: 38),
          ),
        ],
      ),
    );
  }
}
