import 'package:alumini_association/screens/home/drawer/settings/settings_screen.dart';
import 'package:flutter/material.dart';

class AlumniDrawer extends StatelessWidget {
  const AlumniDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white, // Background color of the drawer
        child: ListView(
          padding: EdgeInsets.zero, // Remove default padding
          children: <Widget>[
            // Top section with graduation cap
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white, // Background of the header
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school, // Represents a graduation cap
                    color: Color(0xFF901F20), // Dark Red
                    size: 80,
                  ),
                ],
              ),
            ),
            // Drawer Items
            _buildDrawerItem(
              icon: Icons.people,
              text: 'Alumni Directory',
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Handle navigation or action for Alumni Directory
              },
            ),
            _buildDrawerItem(
              icon: Icons.group,
              text: 'My Connections',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for My Connections
              },
            ),
            _buildDrawerItem(
              icon: Icons.article,
              text: 'Feed',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for Feed
              },
            ),
            _buildDrawerItem(
              icon: Icons.work,
              text: 'Job and Mentorship',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for Job and Mentorship
              },
            ),
            _buildDrawerItem(
              icon: Icons.newspaper,
              text: 'News and Updates',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for News and Updates
              },
            ),
            _buildDrawerItem(
              icon: Icons.volunteer_activism,
              text: 'Donate',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for Donate
              },
            ),
            _buildDrawerItem(
              icon: Icons.message,
              text: 'Messages',
              onTap: () {
                Navigator.pop(context);
                // Handle navigation or action for Messages
              },
            ),
            _buildDrawerItem(
              icon: Icons.settings,
              text: 'Settings',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsScreen()));
              },
            ),
            SizedBox(height: 50), // Spacing before sign out button
            // Sign Out Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // Close the drawer
                    // Handle sign out logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF901F20), // Dark Red
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  icon: Icon(Icons.logout, color: Colors.white),
                  label: Text(
                    'Sign Out',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87, size: 28),
      title: Text(
        text,
        style: TextStyle(
          color: Colors.black87,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    );
  }
}