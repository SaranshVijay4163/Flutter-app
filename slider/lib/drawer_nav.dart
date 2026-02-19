import 'package:flutter/material.dart';
import 'package:slider/contact_us.dart';
import 'package:slider/photo_gallary.dart';
import 'university_campus.dart';
import 'about_us.dart';
import 'home_page.dart';
//import 'package:';

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.50,
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundImage:
                        AssetImage('assets/logo.png'), // Profile image
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Calcutta University',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'caluni1857@gmail.ac.in',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                // Handle navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_accessibility),
              title: const Text("About Us"),
              onTap: () {
                // Handle navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutUsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.login_outlined),
              title: const Text("Contact Us foam"),
              onTap: () {
                // Handle navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_roll_sharp),
              title: const Text("University Campus"),
              onTap: () {
                // Handle navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UniversityCampusPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text("Photo Gallery"),
              onTap: () {
                // Handle navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PhotoGallary()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
