import 'package:flutter/material.dart';
import '../../notification/notification_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Key to manage opening the drawer
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // State variables for all the toggles
  bool _displayProfilePicture = true;
  bool _showBranch = true;
  bool _showBatch = true;
  bool _showCurrentLocation = false;
  bool _showCurrentWorkplace = false;
  bool _showProfessionalExperience = false;

  bool _onlineNotification = true;

  bool _connectRequests = true;
  bool _protection = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.black, size: 22),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Settings',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // --- Profile Settings Section ---
              _buildSectionHeader(title: "Profile Settings"),
              _buildCheckboxItem(
                title: 'Display Profile Picture',
                value: _displayProfilePicture,
                onChanged: (val) {
                  setState(() => _displayProfilePicture = val!);
                },
              ),
              _buildCheckboxItem(
                title: 'Show Branch',
                value: _showBranch,
                onChanged: (val) {
                  setState(() => _showBranch = val!);
                },
              ),
              _buildCheckboxItem(
                title: 'Show Batch',
                value: _showBatch,
                onChanged: (val) {
                  setState(() => _showBatch = val!);
                },
              ),
              _buildCheckboxItem(
                title: 'Show Current Location',
                value: _showCurrentLocation,
                onChanged: (val) {
                  setState(() => _showCurrentLocation = val!);
                },
              ),
              _buildCheckboxItem(
                title: 'Show Current Workplace',
                value: _showCurrentWorkplace,
                onChanged: (val) {
                  setState(() => _showCurrentWorkplace = val!);
                },
              ),
              _buildCheckboxItem(
                title: 'Show Professional Experience',
                value: _showProfessionalExperience,
                onChanged: (val) {
                  setState(() => _showProfessionalExperience = val!);
                },
              ),
              SizedBox(height: 20),

              // --- Notification Settings Section ---
              _buildSectionHeader(title: "Notification Settings"),
              _buildSwitchItem(
                value: _onlineNotification,
                onChanged: (val) {
                  setState(() => _onlineNotification = val);
                },
                title: 'Online notification',
                subtitle: 'On email and phone',
              ),
              SizedBox(height: 20),

              // --- Request Settings Section ---
              _buildSectionHeader(title: "Request Settings"),
              _buildSwitchItem(
                value: _connectRequests,
                onChanged: (val) {
                  setState(() => _connectRequests = val);
                },
                title: 'Connect Requests',
                subtitle: 'Allow connect requests',
              ),
              _buildSwitchItem(
                value: _protection,
                onChanged: (val) {
                  setState(() => _protection = val);
                },
                title: 'Protection for information',
                subtitle: 'We protect your data with SSL',
              ),
              SizedBox(height: 40),

              // --- Save Button ---
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle Save action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF901F20), // Dark Red
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 80), // Extra space for bottom nav bar
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for section headers (e.g., "Profile Settings")
  Widget _buildSectionHeader({required String title}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF901F20), // Dark Red
          ),
        ),
        SizedBox(height: 8),
        Divider(height: 1, thickness: 1, color: Colors.grey[300]),
      ],
    );
  }

  // Helper widget for the Checkbox items
  Widget _buildCheckboxItem({
    required String title,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return CheckboxListTile(
      title: Text(title, style: TextStyle(fontSize: 18)),
      value: value,
      onChanged: onChanged,
      activeColor: Color(0xFF901F20), // Dark Red
      controlAffinity: ListTileControlAffinity.leading, // Checkbox on the left
      contentPadding: EdgeInsets.zero,
    );
  }

  // Helper widget for the toggleable switch items
  Widget _buildSwitchItem({
    required bool value,
    required Function(bool) onChanged,
    required String title,
    required String subtitle,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeThumbColor: Color(0xFF901F20), // Dark Red
      title: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}