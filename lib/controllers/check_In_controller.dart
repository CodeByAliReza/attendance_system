import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample/services/sp_storage.dart';
import 'package:sample/views/check_out_screen.dart';
import 'package:intl/intl.dart';
import '../models/attendance_model.dart';

class CheckInController extends GetxController {
  // -------------------------------------------------
  // ✔ STATES & OBSERVABLES
  // -------------------------------------------------
  final sp = Get.find<SpStorage>();
  Timer? _timer;

  // Live check-in session tracking
  var checkInTime = Rxn<DateTime>();
  var currentTime = DateTime.now().obs;
  var isCheckingIn = false.obs;

  // Manual check-in
  var isManualCheckIn = false.obs;
  var manualCheckInTime = Rxn<TimeOfDay>();
  var manualCheckOutTime = Rxn<TimeOfDay>();

  // Dropdown selections
  var selectedProject = Rxn<String>();
  var selectedActivity = Rxn<String>();
  var selectedSubmittedFor = Rxn<String>();

  // Attendance logs
  var attendanceHistory = <AttendanceModel>[].obs;
  var selfAttendanceHistory = <AttendanceModel>[].obs;

  // Location/User
  String userId = DateTime.now().millisecondsSinceEpoch.toString();
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

  // Dropdown Options
  List<String> projects = ['Project A', 'Project B', 'Project C'];
  List<String> activities = ['Coding', 'Meeting', 'Design'];
  List<String> submittedForOptions = [
    'Aliraza',
    'Hassan',
    'Karym',
    'Raza',
    'Taha',
  ];

  bool get canCheckIn =>
      selectedProject.value != null &&
      selectedActivity.value != null &&
      selectedSubmittedFor.value != null;

  // -------------------------------------------------
  // ✔ DROPDOWN CHANGE HANDLERS
  // -------------------------------------------------
  void onProjectChanged(String? val) {
    selectedProject.value = val;
    update();
  }

  void onActivityChanged(String? val) {
    selectedActivity.value = val;
    update();
  }

  void onSubmittedForChanged(String? val) {
    selectedSubmittedFor.value = val;
    manualCheckInTime.value = null;
    manualCheckOutTime.value = null;
    update();
  }

  // -------------------------------------------------
  // ✔ MANUAL ATTENDANCE LOGIC (attendanceHistory)
  // -------------------------------------------------
  Future<void> pickManualCheckInTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) manualCheckInTime.value = picked;
  }

  Future<void> pickManualCheckOutTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) manualCheckOutTime.value = picked;
  }

  void submitManualAttendance() {
    if (manualCheckInTime.value == null || manualCheckOutTime.value == null) {
      Get.snackbar(
        "Error",
        "{Please select both Check In and Check Out times}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isManualCheckIn.value = true;
    final now = DateTime.now();

    final checkIn = DateTime(
      now.year,
      now.month,
      now.day,
      manualCheckInTime.value!.hour,
      manualCheckInTime.value!.minute,
    );

    final checkOut = DateTime(
      now.year,
      now.month,
      now.day,
      manualCheckOutTime.value!.hour,
      manualCheckOutTime.value!.minute,
    );

    final duration = checkOut.difference(checkIn);
    if (duration.isNegative) {
      Get.snackbar(
        "Error",
        "Check Out time cannot be before Check In time",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final formatter = DateFormat('hh:mm a');

    attendanceHistory.insert(
      0,
      AttendanceModel(
        date: now,
        checkInTime: formatter.format(checkIn),
        checkOutTime: formatter.format(checkOut),
        totalHours: "${hours}h ${minutes}m",
        location: "${latitude.value}, ${longitude.value}",
        submittedFor: selectedSubmittedFor.value,
        project: selectedProject.value,
        activity: selectedActivity.value,
      ),
    );

    Get.snackbar(
      "Success",
      "Attendance submitted for ${selectedSubmittedFor.value}",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    selectedSubmittedFor.value = null;
    manualCheckInTime.value = null;
    manualCheckOutTime.value = null;
  }

  // -------------------------------------------------
  // ✔ AUTO CHECK-IN & CHECK-OUT (SelfAttendanceHistory)
  // -------------------------------------------------
  void checkIn() async {
    final now = DateTime.now();
    checkInTime.value = now;
    isCheckingIn.value = true;

    startTimer();

    await sp.set("checkInTime", now.toIso8601String());
    await sp.set("userId", userId);
    await sp.set("latitude", latitude.value);
    await sp.set("longitude", longitude.value);

    Get.off(() => CheckOutScreen());
  }

  void checkOut() {
    _timer?.cancel();
    final now = DateTime.now();
    final duration = now.difference(checkInTime.value!);

    final formatter = DateFormat('hh:mm a');
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;

    selfAttendanceHistory.insert(
      0,
      AttendanceModel(
        date: now,
        checkInTime: formatter.format(checkInTime.value!),
        checkOutTime: formatter.format(now),
        totalHours: "${hours}h ${minutes}m",
        location: "${latitude.value}, ${longitude.value}",
      ),
    );

    debugPrint("Timer cancelled");
    checkInTime.value = null;
    isCheckingIn.value = false;
    sp.remove("checkInTime");
  }

  // -------------------------------------------------
  // ✔ STORAGE LOADING
  // -------------------------------------------------
  Future<void> loadStoredCheckIn() async {
    final stored = sp.get<String>("checkInTime");

    if (stored != null) {
      checkInTime.value = DateTime.parse(stored);
      isCheckingIn.value = true;

      userId = sp.get<String>("userId") ?? userId;
      latitude.value = sp.get<double>("latitude") ?? 0.0;
      longitude.value = sp.get<double>("longitude") ?? 0.0;
    } else {
      isCheckingIn.value = false;
      checkInTime.value = null;
    }
  }

  // -------------------------------------------------
  // ✔ TIMER & DURATION GETTERS
  // -------------------------------------------------
  void startTimer() {
    _timer?.cancel();
    if (checkInTime.value == null) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      currentTime.value = DateTime.now();
    });
  }

  String get durationHours => checkInTime.value == null
      ? "00"
      : currentTime.value
            .difference(checkInTime.value!)
            .inHours
            .toString()
            .padLeft(2, '0');

  String get durationMinutes => checkInTime.value == null
      ? "00"
      : (currentTime.value.difference(checkInTime.value!).inMinutes % 60)
            .toString()
            .padLeft(2, '0');

  String get durationSeconds => checkInTime.value == null
      ? "00"
      : (currentTime.value.difference(checkInTime.value!).inSeconds % 60)
            .toString()
            .padLeft(2, '0');

  // -------------------------------------------------
  // ✔ LIFECYCLE
  // -------------------------------------------------
  @override
  void onInit() async {
    super.onInit();
    await loadStoredCheckIn();

    if (isCheckingIn.value) {
      startTimer();
      Future.microtask(() => Get.off(() => CheckOutScreen()));
    }

    // Dummy Seed Data
    attendanceHistory.add(
      AttendanceModel(
        date: DateTime(2025, 12, 5),
        checkInTime: "10:00 AM",
        checkOutTime: "07:10 PM",
        totalHours: "7h 10m",
        location: "Sharjah, UAE",
        project: "Project A",
        activity: "Coding",
        submittedFor: "Employee 1",
      ),
    );

    selfAttendanceHistory.add(
      AttendanceModel(
        date: DateTime(2025, 12, 5),
        checkInTime: "10:00 AM",
        checkOutTime: "07:10 PM",
        totalHours: "7h 10m",
        location: "Sharjah, UAE",
        project: "Project A",
        activity: "Coding",
        submittedFor: "Employee 1",
      ),
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
