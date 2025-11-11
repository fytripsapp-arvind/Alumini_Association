import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selectedFilter = 'All'; // To keep track of the selected filter

  // Mock data for the notifications
  final List<Map<String, dynamic>> notifications = [
    {
      "text": "New event posted by \"Department of CSE\"",
      "time": "1hr",
      "isUnread": true
    },
    {
      "text": "Samara Patel accepted your connect request",
      "time": "4hr",
      "isUnread": false
    },
    {
      "text": "Event Reminder by Webinar hosted by \"Department of CSE\"",
      "time": "5hr",
      "isUnread": true
    },
    {
      "text": "Abhay Singh Batch 2003 accepted your connect request",
      "time": "5hr",
      "isUnread": false
    },
    {
      "text": "New event posted by \"Department of EE\"",
      "time": "8hr",
      "isUnread": false
    },
    {
      "text": "Raman Singh Btech 2006 send you connect request",
      "time": "9hr",
      "isUnread": true
    },
    {
      "text": "New event posted by \"Department of CSE\"",
      "time": "11hr",
      "isUnread": true
    },
    {
      "text": "Raman Singh BTech(CSE) Batch 2005 send you connect request",
      "time": "2d",
      "isUnread": false
    },
    {
      "text": "Samara Patel accepted your connect request",
      "time": "2d",
      "isUnread": true
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 22),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Notifications', // Corrected typo from "Notificatons"
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filter Chips Section
          _buildFilterChips(),
          // Notification List Section
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationItem(
                  text: notification['text'],
                  time: notification['time'],
                  isUnread: notification['isUnread'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget for the horizontal filter chips
  Widget _buildFilterChips() {
    final filters = ['All', 'Connections', 'Events', 'General'];
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final bool isSelected = _selectedFilter == filter;
          return ChoiceChip(
            label: Text(
              filter,
              style: TextStyle(
                color: isSelected ? Colors.white : Color(0xFF901F20),
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: isSelected,
            onSelected: (bool selected) {
              if (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
                // Add logic here to filter the notification list
              }
            },
            selectedColor: Color(0xFF901F20), // Dark red
            backgroundColor: Colors.white,
            shape: StadiumBorder(
              side: BorderSide(
                color: Color(0xFF901F20), // Dark red border
                width: 1.5,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          );
        },
      ),
    );
  }

  // Widget for a single notification item
  Widget _buildNotificationItem(
      {required String text, required String time, required bool isUnread}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Unread dot
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            child: isUnread
                ? CircleAvatar(
              radius: 7,
              backgroundColor: Color(0xFF901F20), // Dark red
            )
                : SizedBox(width: 14), // Placeholder for alignment
          ),
          SizedBox(width: 5),
          // Notification Text
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          SizedBox(width: 10),
          // Time and Options
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 4),
              Icon(Icons.more_vert, color: Colors.grey[400]),
            ],
          ),
        ],
      ),
    );
  }

  // Bottom Navigation Bar (reused from previous example)
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF901F20), // Dark Red
        unselectedItemColor: Colors.grey[600],
        currentIndex: 0, // Set 'Home' as the selected item
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'People',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}