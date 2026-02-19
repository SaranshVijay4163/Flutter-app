import 'package:flutter/material.dart';
import 'package:slider/about_us.dart';

class UniversityCampusPage extends StatelessWidget {
  const UniversityCampusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calcutta University Campus"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Campus image at the top
            Image.asset(
              'assets/image2.jpg', // Replace with the path to your image
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),

            // Title and description
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      "Welcome to Calcutta University",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Center(
                    child: Text(
                      "Founded in 1857, Calcutta University is one of the oldest and most prestigious universities in India. "
                      "It has a rich heritage, a sprawling campus, and a commitment to academic excellence. "
                      "The university offers a wide range of undergraduate, postgraduate, and research programs across various disciplines.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),

            // Features of the campus
            _buildFeatureSection(
              title: "Departments",
              items: [
                "Department of Arts",
                "Department of Science",
                "Department of Commerce",
                "Department of Engineering",
                "Department of Law",
              ],
            ),
            _buildFeatureSection(
              title: "Libraries",
              items: [
                "Central Library",
                "Science Library",
                "Heritage Library",
                "Digital Library",
              ],
            ),
            _buildFeatureSection(
              title: "Hostels",
              items: [
                "Boys' Hostel",
                "Girls' Hostel",
                "International Students' Hostel",
              ],
            ),
            _buildFeatureSection(
              title: "Events & Activities",
              items: [
                "Annual Cultural Fest",
                "Seminars and Conferences",
                "Sports Meet",
                "Workshops and Training",
              ],
            ),

            const SizedBox(height: 30),
            Container(
              color: Colors.blueGrey[900],
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Contact Us",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Calcutta University, Kolkata, West Bengal",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Phone: +91 33 2241 0071",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Email: info@caluniv.ac.in",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.facebook, color: Colors.white),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.wechat_sharp, color: Colors.white),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.web, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _hoverableText(BuildContext context, String text, Color color) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => const AboutUsPage(),
        child: Text(
          text,
          style: TextStyle(fontSize: 16, color: color),
        ),
      ),
    );
  }


  // Widget to build a feature section with a title and bullet points
  Widget _buildFeatureSection({required String title, required List<String> items}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title of the section
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // List of items in bullet points
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.circle, size: 8, color: Colors.black54), // Bullet point
                  const SizedBox(width: 8),
                  Text(
                    item,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  
                ],
              ),
            ),
          ),
          const SizedBox(height: 16), // Spacing after the section
        ],
      ),
    );
  }
}
