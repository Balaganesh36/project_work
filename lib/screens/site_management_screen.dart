// lib/screens/site_management_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SiteManagementScreen extends StatefulWidget {
  @override
  _SiteManagementScreenState createState() => _SiteManagementScreenState();
}

class _SiteManagementScreenState extends State<SiteManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _senderNameController = TextEditingController();
  final _receiverNameController = TextEditingController();
  final _receivedAmountController = TextEditingController();
  final _balanceAmountController = TextEditingController();
  final _siteNameController = TextEditingController();
  final _siteNumberController = TextEditingController();
  final _searchController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  List<SiteEntry> _entries = [];
  List<SiteEntry> _filteredEntries = [];

  @override
  void initState() {
    super.initState();
    _filteredEntries = _entries;
    _searchController.addListener(_filterEntries);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterEntries);
    _searchController.dispose();
    super.dispose();
  }

  void _filterEntries() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredEntries = _entries.where((entry) {
        return entry.siteName.toLowerCase().contains(query) ||
            entry.siteNumber.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
  }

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
          "Site Amount Management",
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // === Form Title ===
                  Text(
                    "Add New Entry",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),

                  // === Input Fields ===
                  _buildTextField(_senderNameController, "Sender Name"),
                  _buildTextField(_receiverNameController, "Receiver Name"),
                  _buildTextField(_receivedAmountController, "Received Amount"),
                  _buildTextField(_balanceAmountController, "Balance Amount"),
                  _buildTextField(_siteNameController, "Site Name"),
                  _buildTextField(_siteNumberController, "Site Number"),

                  // === Date Picker (like Site Number field) ===
                  Text(
                    "Date",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[400]!),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDate(_selectedDate),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          Icon(
                            Icons.calendar_today,
                            size: 20,
                            color: Colors.grey[600],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16),

                  // === Save Button ===
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A237E),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        "Save Entry",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  // === Search Bar ===
                  Text(
                    "Search Sites",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Search by site name or number...",
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 12),

                  // === Saved Entries Title ===
                  Text(
                    "Saved Entries",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),

                  // === Entries List ===
                  _filteredEntries.isEmpty
                      ? Center(
                          child: Text(
                            "No entries found",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: _filteredEntries.length,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final entry = _filteredEntries[index];
                            return Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildInfoRow(
                                    "Sender Name",
                                    entry.senderName,
                                  ),
                                  _buildInfoRow(
                                    "Receiver Name",
                                    entry.receiverName,
                                  ),
                                  _buildInfoRow("Date", entry.date),
                                  _buildInfoRow(
                                    "Received Amount",
                                    entry.receivedAmount,
                                  ),
                                  _buildInfoRow(
                                    "Balance Amount",
                                    entry.balanceAmount,
                                  ),
                                  _buildInfoRow("Site Name", entry.siteName),
                                  _buildInfoRow(
                                    "Site Number",
                                    entry.siteNumber,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.grey[700],
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label is required';
          }
          return null;
        },
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newEntry = SiteEntry(
        senderName: _senderNameController.text.trim(),
        receiverName: _receiverNameController.text.trim(),
        receivedAmount: _receivedAmountController.text.trim(),
        balanceAmount: _balanceAmountController.text.trim(),
        siteName: _siteNameController.text.trim(),
        siteNumber: _siteNumberController.text.trim(),
        date: _formatDate(_selectedDate),
      );

      setState(() {
        _entries.insert(0, newEntry);
        _filteredEntries = _entries; // Reset filter after adding
        _searchController.clear(); // Clear search
      });

      // Clear all fields
      _senderNameController.clear();
      _receiverNameController.clear();
      _receivedAmountController.clear();
      _balanceAmountController.clear();
      _siteNameController.clear();
      _siteNumberController.clear();
      _selectedDate = DateTime.now();
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: label == "Date" ? Colors.blue : Colors.grey[600],
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// === Data Model ===
class SiteEntry {
  final String senderName;
  final String receiverName;
  final String receivedAmount;
  final String balanceAmount;
  final String siteName;
  final String siteNumber;
  final String date;

  SiteEntry({
    required this.senderName,
    required this.receiverName,
    required this.receivedAmount,
    required this.balanceAmount,
    required this.siteName,
    required this.siteNumber,
    required this.date,
  });
}
