import 'package:flutter/material.dart';
import '../profile/profile_screen.dart';
import 'drawer/drawer.dart'; // Assuming you have this file
import 'notification/notification_screen.dart' hide AlumniDrawer; // Assuming you have this file

// --- Placeholder screens for navigation ---
// You should replace these with your actual screen widgets
class PeopleScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('People Page')));
}

class SearchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Search Page')));
}

class EventsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Events Page')));
}
// ------------------------------------------

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _homeScrollController = ScrollController();
  int _selectedIndex = 0; // State variable to track the selected tab

  // List of pages to be displayed by the IndexedStack
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    // Initialize the pages list
    _pages = [
      _buildHomePage(),
      PeopleScreen(),
      SearchScreen(),
      EventsScreen(),
      ProfileScreen(),
    ];
  }

  @override
  void dispose() {
    _homeScrollController.dispose(); // Dispose the controller
    super.dispose();
  }

  // Function to handle tab selection
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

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
          icon: Icon(Icons.menu, color: Colors.black, size: 30),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black, size: 30),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationScreen()));
            },
          ),
          SizedBox(width: 10),
        ],
      ),
      drawer: AlumniDrawer(),
      // Use IndexedStack to keep the state of each page alive
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // Use the standard Scaffold.bottomNavigationBar property
      bottomNavigationBar: _buildBottomNavigationBar(),
      // Use the standard Scaffold.floatingActionButton property
      // Conditionally show the FAB only on the Home page (index 0)
      floatingActionButton: _selectedIndex == 0 ? _buildScrollToTopButton() : null,
    );
  }

  // Helper method for the Home Page content
  Widget _buildHomePage() {
    return SingleChildScrollView(
      controller: _homeScrollController, // Attach the scroll controller
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: 10),
            // User Profile Section
            Row(
              children: <Widget>[
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
                  backgroundColor: Colors.grey[200],
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Hello Raman',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    Text(
                      'Stay connected with your alma mater!',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),

            // Alumni Spotlights Section
            Text(
              'Alumni Spotlights',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF901F20)),
            ),
            SizedBox(height: 15),
            Container(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  _buildAlumniSpotlightItem('Dr. Kate', 'Batch 2005 CSE', 'https://randomuser.me/api/portraits/women/65.jpg'),
                  _buildAlumniSpotlightItem('Dr. Raj', 'Batch 2012 CSE', 'https://randomuser.me/api/portraits/men/45.jpg'),
                  _buildAlumniSpotlightItem('Mrs. G', 'Batch 2004 CSE', 'https://randomuser.me/api/portraits/women/15.jpg'),
                  _buildAlumniSpotlightItem('Mr. Rick', 'Batch 2004 CSE', 'https://randomuser.me/api/portraits/men/25.jpg'),
                  _buildAlumniSpotlightItem('Dr. Sheldon', 'Batch 2005 CSE', 'https://randomuser.me/api/portraits/men/80.jpg'),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Connect with your Batchmates Section
            Text(
              'Connect with your Batchmates',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF901F20)),
            ),
            SizedBox(height: 15),
            Container(
              height: 190,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  _buildBatchmateItem('Samara Patel', 'B.Tech(CSE)\n2002', 'https://randomuser.me/api/portraits/women/70.jpg'),
                  _buildBatchmateItem('Karan Gill', 'B.Tech(ME)\n2002', 'https://randomuser.me/api/portraits/men/50.jpg'),
                  _buildBatchmateItem('Ria Kapoor', 'B.Tech(CSE)\n2002', 'https://randomuser.me/api/portraits/women/80.jpg'),
                  _buildBatchmateItem('Karan Gill', 'B.Tech(ME)\n2002', 'https://randomuser.me/api/portraits/men/50.jpg'),
                ],
              ),
            ),
            SizedBox(height: 30),

            // News and Updates Section
            Text(
              'News and Updates',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF901F20)),
            ),
            SizedBox(height: 15),
            Container(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  _buildNewsCard('https://picsum.photos/id/237/200/100', 'College Conducted Successful Workshop on "Artificial Intelligence and Machine Learning"'),
                  _buildNewsCard('https://picsum.photos/id/1084/200/100', 'Jasmeen Kaur Final Year CSE Student wins Horse Riding Tournament held in Delhi'),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Upcoming Events Section
            Text(
              'Upcoming Events',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF901F20)),
            ),
            SizedBox(height: 15),
            _buildEventCard('Annual Convocation Ceremony to held on 12 August in presence of SDO'),
            SizedBox(height: 80), // Space for the bottom navigation bar
          ],
        ),
      ),
    );
  }

  // Helper widget for the Scroll-to-Top FAB
  Widget _buildScrollToTopButton() {
    return FloatingActionButton(
      onPressed: () {
        // Implement scroll to top functionality
        _homeScrollController.animateTo(
          0, // Scroll to the top
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
      backgroundColor: Colors.grey[300],
      child: Icon(Icons.keyboard_arrow_up, color: Colors.black),
    );
  }

  // --- All your other _build helper methods remain identical ---

  Widget _buildAlumniSpotlightItem(String name, String batch, String imageUrl) {
    // ... (Your existing code, no changes)
    return Container(
      width: 100,
      margin: EdgeInsets.only(right: 15),
      child: Column(
        children: <Widget>[
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(imageUrl),
            backgroundColor: Colors.grey[200],
          ),
          SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            batch,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildBatchmateItem(String name, String details, String imageUrl) {
    // ... (Your existing code, no changes)
    return Container(
      width: 140,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  details,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Color(0xFF901F20), // Dark Red
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard(String imageUrl, String title) {
    // ... (Your existing code, no changes)
    return Container(
      width: 280,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(String eventText) {
    // ... (Your existing code, no changes)
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xFFFFF0F0), // Light red background
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFF901F20).withOpacity(0.3)),
      ),
      child: Text(
        eventText,
        style: TextStyle(
          color: Color(0xFF901F20), // Dark Red text
          fontSize: 16,
        ),
      ),
    );
  }

  // --- Updated Bottom Navigation Bar Method ---
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, -3), // changes position of shadow
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF901F20), // Dark Red
        unselectedItemColor: Colors.grey[600],
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        // --- Add these two lines ---
        currentIndex: _selectedIndex, // Highlights the current tab
        onTap: _onItemTapped,      // Calls the function when a tab is tapped
        // ---------------------------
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