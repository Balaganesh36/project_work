// user_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UserProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Profile", style: GoogleFonts.poppins()),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/avatar.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                margin: EdgeInsets.only(bottom: 16),
              ),
              Text(
                "Worker Name",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              _buildListItem("Mobile Number"),
              _buildListItem("Aadhar Number"),
              _buildListItem("Emergency Contact"),
              _buildListItem("City"),
              _buildListItem("State"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(String label) {
    return ListTile(
      title: Text(label, style: GoogleFonts.poppins()),
      trailing: Icon(Icons.arrow_forward, color: Colors.grey[500]),
    );
  }
}
