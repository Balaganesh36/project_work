import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_work/screens/attendance_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/site_name_number_screen.dart';
import 'screens/salary_details_screen.dart';
import 'screens/add_user_screen.dart';
import 'screens/salary_report_screen.dart';
import 'screens/attendance_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/site_management_screen.dart';
import 'screens/user_list_screen.dart';
import 'models/attendance_entry.dart';
import 'screens/user_list_screen.dart';
import 'models/user.dart';
import 'screens/salary_details_screen.dart';

List<User> globalUserList = [];

List<AttendanceEntry> globalAttendanceRecords = [];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TNQTECH HR App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),

        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ).apply(fontSizeFactor: 0.9),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: const Color(0xFF1A237E),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A237E),
            foregroundColor: Colors.white,
            textStyle: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: DashboardScreen(),
      routes: {
        '/dashboard': (context) => DashboardScreen(),
        '/add_site': (context) => SiteNameNumberScreen(),
        '/salary_details': (context) => SalaryDetailsScreen(),
        '/add_user': (context) => AddUserScreen(),
        '/salary_report': (context) => SalaryReportScreen(),
        '/attendance_view': (context) => AttendanceScreen(),
        '/user_profile': (context) => UserProfileScreen(),
        '/site_amount_management': (context) => SiteManagementScreen(),
        '/user_list': (context) => UserListScreen(),
      },
    );
  }
}
