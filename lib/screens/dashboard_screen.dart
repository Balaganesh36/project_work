// lib/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../main.dart';
import 'attendance_screen.dart';
import 'attendance_view_screen.dart' show ViewAttendanceScreen;
import 'site_management_screen.dart';
import 'site_name_number_screen.dart';
import 'add_user_screen.dart';
import 'user_list_screen.dart';

import 'salary_details_screen.dart';
import 'salary_report_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8, top: 10, bottom: 0.1),
          child: Image.asset(
            "assets/logo.jpg",
            fit: BoxFit.contain,
            width: 40,
            height: 40,
          ),
        ),
        titleSpacing: 0.5,
        title: Text(
          "TNQTECH",
          style: GoogleFonts.poppins(
            fontSize: isWeb ? 32 : 27,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundImage: AssetImage('assets/add user.png'),
              radius: isWeb ? 24 : 20,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.help, size: isWeb ? 36 : 32, color: Colors.blue),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: false,
        toolbarHeight: isWeb ? 70 : 60,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            children: [
              Expanded(
                child: GridView.count(
                  crossAxisCount: isWeb ? 4 : 3,
                  crossAxisSpacing: isWeb ? 20 : 16,
                  mainAxisSpacing: isWeb ? 20 : 16,
                  childAspectRatio: isWeb ? 0.85 : 0.85,
                  children: List.generate(_titles.length, (index) {
                    final title = _titles[index];
                    final imagePath = _iconPaths[index];

                    VoidCallback onTap = () {
                      if (title == "Attendance") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AttendanceScreen(),
                          ),
                        );
                      } else if (title == "View Attendance") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ViewAttendanceScreen(
                              attendanceRecords: globalAttendanceRecords,
                            ),
                          ),
                        );
                      } else if (title == "Site management") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SiteManagementScreen(),
                          ),
                        );
                      } else if (title == "Site Name/No") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SiteNameNumberScreen(),
                          ),
                        );
                      } else if (title == "Salary Report") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SalaryReportScreen(),
                          ),
                        );
                      } else if (title == "Salary Details") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SalaryDetailsScreen(),
                          ),
                        );
                      } else if (title == "User list") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserListScreen(),
                          ),
                        );
                      } else if (title == "Add New User") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddUserScreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("$title clicked")),
                        );
                      }
                    };

                    return _buildIconTile(
                      context,
                      imagePath,
                      title,
                      onTap,
                      isWeb,
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconTile(
    BuildContext context,
    String imagePath,
    String title,
    VoidCallback onTap,
    bool isWeb,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isWeb ? 72 : 64,
              height: isWeb ? 72 : 64,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
            ),
            SizedBox(height: isWeb ? 12 : 8),
            SizedBox(
              width: double.infinity,
              child: AutoSizeText(
                title,
                style: GoogleFonts.poppins(
                  fontSize: isWeb ? 12 : 10,
                  color: Colors.grey[800],
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                minFontSize: isWeb ? 10 : 7,
              ),
            ),
          ],
        ),
      ),
    );
  }

  final List<String> _titles = [
    "Site management",
    "Attendance",
    "Site Name/No",
    "Salary Details",
    "User list",
    "Add New User",
    "View Attendance",
    "Salary Report",
    "Gallery",
  ];

  final List<String> _iconPaths = [
    "assets/site.png",
    "assets/att.png",
    "assets/name.png",
    "assets/salary.png",
    "assets/user.png",
    "assets/add user.png",
    "assets/view att.png",
    "assets/report.png",
    "assets/img.png",
  ];
}
