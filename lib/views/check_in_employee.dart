import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample/controllers/check_In_controller.dart';
import 'package:sample/views/initial_screen.dart';

class CheckInEmployee extends StatelessWidget {
  final controller = Get.put(CheckInController());

  CheckInEmployee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Check In Employees', style: TextStyle(fontSize: 20)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.to(InitialScreen()),
        ),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // // Instruction Card
              // Container(
              //   padding: const EdgeInsets.all(16),
              //   decoration: BoxDecoration(
              //     color: Colors.blue,
              //     borderRadius: BorderRadius.circular(16),
              //     boxShadow: [],
              //   ),
              //   child: Row(
              //     children: [
              //       Container(
              //         padding: EdgeInsets.all(10),
              //         decoration: BoxDecoration(
              //           color: Colors.white.withValues(alpha: 0.2),
              //           borderRadius: BorderRadius.circular(12),
              //         ),
              //         child: Icon(
              //           Icons.info_outline,
              //           color: Colors.white,
              //           size: 24,
              //         ),
              //       ),
              //       SizedBox(width: 12),
              //       Expanded(
              //         child: Text(
              //           'Select Project, Activity, and Employee to submit attendance',
              //           style: TextStyle(
              //             fontSize: 13,
              //             color: Colors.white,
              //             fontWeight: FontWeight.w500,
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),

              // SizedBox(height: 24),
              // Dropdowns
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => _buildDropdown(
                        hint: "Project",
                        value: controller.selectedProject.value,
                        items: controller.projects,
                        onChanged: controller.onProjectChanged,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () => _buildDropdown(
                        hint: "Activity",
                        value: controller.selectedActivity.value,
                        items: controller.activities,
                        onChanged: controller.onActivityChanged,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Obx(
                () => _buildDropdown(
                  hint: "Submit for",
                  value: controller.selectedSubmittedFor.value,
                  items: controller.submittedForOptions,
                  onChanged: controller.onSubmittedForChanged,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Obx(() {
                    if (controller.selectedSubmittedFor.value != null) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minWidth: constraints.maxWidth,
                                  ),
                                  child: DataTable(
                                    columnSpacing: 26,
                                    headingRowHeight: 40,
                                    dataRowHeight: 40,
                                    columns: const [
                                      DataColumn(
                                        label: Text(
                                          'Employee',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          'Check In',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          'Check Out',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ],
                                    rows: [
                                      DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              controller
                                                  .selectedSubmittedFor
                                                  .value!,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Obx(
                                              () => Text(
                                                controller
                                                        .manualCheckInTime
                                                        .value
                                                        ?.format(context) ??
                                                    'Select Time',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color:
                                                      controller
                                                              .manualCheckInTime
                                                              .value ==
                                                          null
                                                      ? Colors.grey
                                                      : Color(0xFF0260FF),
                                                ),
                                              ),
                                            ),
                                            onTap: () => controller
                                                .pickManualCheckInTime(context),
                                          ),
                                          DataCell(
                                            Obx(
                                              () => Text(
                                                controller
                                                        .manualCheckOutTime
                                                        .value
                                                        ?.format(context) ??
                                                    'Select Time',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color:
                                                      controller
                                                              .manualCheckOutTime
                                                              .value ==
                                                          null
                                                      ? Colors.grey
                                                      : Color(0xFF0260FF),
                                                ),
                                              ),
                                            ),
                                            onTap: () => controller
                                                .pickManualCheckOutTime(
                                                  context,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 20),

                          ElevatedButton(
                            onPressed: controller.submitManualAttendance,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF0260FF),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Center(
                              child: Text("Submit Attendance"),
                            ),
                          ).paddingSymmetric(horizontal: 15),

                          const SizedBox(height: 20),
                        ],
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
                ),
              ),

              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFF0260FF),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: const Text(
                    " Attendance History",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ).paddingSymmetric(vertical: 16),
              Expanded(
                child: Obx(
                  () => SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: NeverScrollableScrollPhysics(),
                      child: DataTable(
                        horizontalMargin: 0,
                        headingRowHeight: 32,
                        dataRowMinHeight: 32,
                        dataRowMaxHeight: 40,
                        columnSpacing: 12,
                        headingTextStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        dataTextStyle: const TextStyle(fontSize: 12),
                        columns: const [
                          DataColumn(label: Text('Employee')),
                          DataColumn(label: Text('Project')),
                          DataColumn(label: Text('Activity')),
                          DataColumn(label: Text('Check In')),
                          DataColumn(label: Text('Check Out')),
                        ],
                        rows: controller.attendanceHistory.map((historyItem) {
                          return DataRow(
                            cells: [
                              DataCell(Text(historyItem.submittedFor ?? '--')),
                              DataCell(Text(historyItem.project ?? '--')),
                              DataCell(Text(historyItem.activity ?? '--')),
                              DataCell(Text(historyItem.checkInTime)),
                              DataCell(Text(historyItem.checkOutTime)),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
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
}
