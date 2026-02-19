import 'package:flutter/material.dart';
import 'about_us.dart';
import 'drawer_nav.dart';
import 'slide_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void navigateToAboutUs(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AboutUsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const NavDrawer(),
     // backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: const Text("University Of Calcutta"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
 SizedBox(
              width: 2700,
              child: SlideScreen(), // Use the Slider widget here
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.blue[200],
                  borderRadius: BorderRadius.circular(1),
                  border: Border.all(
                    color: Colors.black,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _hoverableText(
                      context,
                      'Ceremony for Conferring Ph.D. Degrees and awarding of Medals',
                      Colors.blue,
                    ),
                    const SizedBox(height: 10),
                    _hoverableText(
                      context,
                      'Sanskrit Award and Book Launched by Padma'
                      ' Vibhushan Dr Karan Singh',
                      Colors.black,
                    ),
                    const SizedBox(height: 8),
                    _hoverableText(
                      context,
                      'Admission Notice 2024 [Click here]',
                      Colors.white,
                    ),
                    const SizedBox(height: 8),
                    _hoverableText(
                      context,
                      'Notice --- In compliance with directions passed in WPO 769 of 2024 by the Hon\'ble High Court',
                      Colors.green,
                    ),
                    const SizedBox(height: 8),
                    _hoverableText(
                      context,
                      'Formation of Anti-Ragging Committee for 2024-2025',
                      Colors.yellowAccent,
                    ),
                    const SizedBox(height: 8),
                    _hoverableText(
                      context,
                      '[Click here for Anti-ragging poster]',
                      Colors.red,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/image.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
             _hoverableText(context, 'Administrative Officers',
             Colors.black),

            const SizedBox(height: 10),
            _hoverableText(context, 'Deans of the Faculties',
            Colors.black),

            const SizedBox(height: 20),
            _hoverableText(context, 'Digital Collections',
            Colors.black),

            
             const SizedBox(height: 20),
             _hoverableText(context, 'University Examinations',
             Colors.black),
            
             const SizedBox(height: 20),
             _hoverableText(context, 'UCSTA',
             Colors.black),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/round_pic1.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _hoverableText(context, 'Asutosh Museum of Indian Art',
             Colors.black),

            const SizedBox(height: 10),
            _hoverableText(context, 'University Publications',
             Colors.black),

            const SizedBox(height: 20),
             _hoverableText(context, 'University Halls & Hostels',
             Colors.black),

            const SizedBox(height: 10),
            _hoverableText(context, 'Forms & Download (Ph.D/D.Sc/Regulations/ \n            Registration/Migration etc.)',
            Colors.black),

            const SizedBox(height: 20),
            _hoverableText(context,  'Malaviya Mission Teacher Training Centre \n            (MMTTC) formerly HRDC',
            Colors.black),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),    
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/round_pic3.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _hoverableText(context, 'News & Announcements',
             Colors.black),

            const SizedBox(height: 10),
            _hoverableText(context, 'Important Notifications',
             Colors.black),

            const SizedBox(height: 20),
            _hoverableText(context, 'CCF - UG',
             Colors.black),

            const SizedBox(height: 10),
            _hoverableText(context, 'CBCS - UG',
             Colors.black),

            const SizedBox(height: 20),
             _hoverableText(context, 'CBCS - PG',
             Colors.black),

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

  Widget _hoverableText(BuildContext context, String text, Color color) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => navigateToAboutUs(context),
        child: Text(
          text,
          style: TextStyle(fontSize: 16, color: color),
        ),
      ),
    );
  }
}