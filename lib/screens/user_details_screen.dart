// lib/screens/user_details_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/user.dart';

class UserDetailsScreen extends StatelessWidget {
  final User user;

  const UserDetailsScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "User Details",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === User Photo ===
                Center(child: _buildUserPhoto()),
                SizedBox(height: 24),

                // === User Details ===
                _buildDetailRow("User Name", user.name),
                _buildDetailRow("User ID", user.id),
                _buildDetailRow("Mobile Number", user.mobile),
                _buildDetailRow("Emergency Contact", user.emergencyContact),
                _buildDetailRow("City", user.city),
                _buildDetailRow("State", user.state),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserPhoto() {
    // For Web: use photoBytes
    if (kIsWeb && user.photoBytes != null) {
      return Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: MemoryImage(user.photoBytes!),
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    // For Mobile: use photoPath
    else if (user.photoPath != null) {
      return FutureBuilder<Uint8List?>(
        future: _loadImageBytes(user.photoPath!),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.data != null) {
            return Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: MemoryImage(snapshot.data!),
                  fit: BoxFit.cover,
                ),
              ),
            );
          } else {
            return _buildPlaceholder();
          }
        },
      );
    }
    // No photo
    else {
      return _buildPlaceholder();
    }
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey[200],
      ),
      child: Icon(Icons.person, size: 60, color: Colors.grey[600]),
    );
  }

  Future<Uint8List?> _loadImageBytes(String photoPath) async {
    try {
      final file = File(photoPath);
      if (await file.exists()) {
        return await file.readAsBytes();
      }
    } catch (e) {
      print("Image load error: $e");
    }
    return null;
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
