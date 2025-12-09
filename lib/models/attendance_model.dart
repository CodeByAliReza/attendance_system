class AttendanceModel {
  final String? employeeId;
  final String? submittedFor;
  final DateTime date;
  final String checkInTime;
  final String checkOutTime;
  final String totalHours;
  final String location;

  final String? project;
  final String? activity;

  AttendanceModel({
    this.employeeId,
    this.submittedFor,
    this.project,
    this.activity,
    required this.date,
    required this.checkInTime,
    required this.checkOutTime,
    required this.totalHours,
    required this.location,
  });
}
