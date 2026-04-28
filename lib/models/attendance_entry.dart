// lib/models/attendance_entry.dart
class AttendanceEntry {
  final String userName;
  final String userId;
  final String date;
  final String status;
  final String duration;
  final String adminName;

  AttendanceEntry({
    required this.userName,
    required this.userId,
    required this.date,
    required this.status,
    required this.duration,
    required this.adminName,
  });
}
