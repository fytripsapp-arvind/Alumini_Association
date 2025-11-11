import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // State variables for the switches
  bool _activityVisible = true;
  bool _showDonationDate = false;
  bool _allowConnect = false;

  @override
  Widget build(BuildContext context) {
    // This screen is designed to be inside an IndexedStack
    // so it doesn't need its own Scaffold.
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- My Profile Section ---
            _buildSectionHeader(title: "My Profile", icon: Icons.person_outline),
            SizedBox(height: 10),
            Row(
              children: <Widget>[
                // Profile picture with '+' badge
                Stack(
                  clipBehavior: Clip.none, // Allow badge to overflow
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(
                          'https://randomuser.me/api/portraits/men/4.jpg'), // Placeholder image
                      backgroundColor: Colors.grey[200],
                    ),
                    Positioned(
                      bottom: -4,
                      right: -4,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Color(0xFFFDB813), // Yellow color
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(Icons.add, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                // User Details
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Ramanjot Singh',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Alumni',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    Text(
                      'BTech (ME) 2019',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    Text(
                      'Chandigarh',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),

            // --- Experience Section ---
            _buildSectionHeader(title: "Experience"),
            SizedBox(height: 10),
            _buildExperienceItem(
              jobTitle: 'Software Developer at Digital Labs',
              year: '2019',
              location: 'Chandigarh',
            ),
            SizedBox(height: 30),

            // --- Activity Section ---
            _buildSectionHeader(title: "Activity"),
            SizedBox(height: 10),
            Text(
              'Attended Fateh Marathon held in college campus on 30 November',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            SizedBox(height: 10),
            Text(
              'Donated ₹6000 to Infrastructure Campaign', // Using the Rupee symbol
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            SizedBox(height: 30),

            // --- General Settings Section ---
            _buildSectionHeader(title: "General Settings"),
            SizedBox(height: 10),
            _buildSettingItem(
              value: _activityVisible,
              onChanged: (val) {
                setState(() => _activityVisible = val);
              },
              title: 'Activity',
              subtitle: 'Allow users to see your activity',
            ),
            _buildSettingItem(
              value: _showDonationDate,
              onChanged: (val) {
                setState(() => _showDonationDate = val);
              },
              title: 'Show Donation Date',
              subtitle: 'Donation date is displayed to other users',
            ),
            _buildSettingItem(
              value: _allowConnect,
              onChanged: (val) {
                setState(() => _allowConnect = val);
              },
              title: 'Allow users to connect',
              subtitle: 'Allows people to message you on app directly',
            ),
            SizedBox(height: 40),

            // --- Edit Profile Button ---
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Handle edit profile action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF901F20), // Dark Red
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                child: Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20), // Padding at the bottom
          ],
        ),
      ),
    );
  }

  // Helper widget for section headers (e.g., "My Profile", "Experience")
  Widget _buildSectionHeader({required String title, IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.black54, size: 28),
              SizedBox(width: 8),
            ],
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF901F20), // Dark Red
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Divider(height: 1, thickness: 1, color: Colors.grey[300]),
      ],
    );
  }

  // Helper widget for the Experience item
  Widget _buildExperienceItem(
      {required String jobTitle, required String year, required String location}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          jobTitle,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 4),
        Text(
          year,
          style: TextStyle(fontSize: 15, color: Colors.grey[600]),
        ),
        Text(
          location,
          style: TextStyle(fontSize: 15, color: Colors.grey[600]),
        ),
      ],
    );
  }

  // Helper widget for the toggleable setting items
  Widget _buildSettingItem(
      {required bool value,
        required Function(bool) onChanged,
        required String title,
        required String subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Color(0xFF901F20), // Dark Red
          ),
        ],
      ),
    );
  }
}