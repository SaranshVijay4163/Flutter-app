import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor: Colors.blue,
      ),
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image at the top
            Image.asset(
              'assets/image2.jpg',  // Path to your image
              width: 2700,          //double.infinity,   // Full width of the container
                                    //height: 100,              // Adjust the height as needed
              fit: BoxFit.cover,        // Image fit type (cover the container area)
            ),
            const SizedBox(height: 10), // Spacer between the image and boxes

            // Horizontal boxes at the top
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildBoxWithBullets(
                    title: '',
                    bulletPoints: [
                      'Jurisdiction',
                      'Minutes of the Senate, 1857',
                      'University Song',
                      'Seals of the University',
                      'Heritage Buildings',
                      'Notable Firsts',
                      'Nobel Laureates',
                    ],
                  ),
                  _buildBoxWithBullets(
                    title: '',
                    bulletPoints: [
                      'Distinguished Alumni',
                      'Distinguished Teachers',
                      'Honoris Causa',
                      'Scholarships',
                      'Eminent Teacher Awards (1998 - 2020)',
                    ],
                  ),
                  _buildBoxWithBullets(
                    title: '',
                    bulletPoints: [
                      'Endowment Lectures/Medals/Scholarships/',
                      'Fellowship/Chairs of Excellence',
                      'Down memory lane: some of our Earliest Affiliated Colleges',
                      'Down memory lane: Glimpses of some of the Departments of the University',
                    ],
                  ),
                  const SizedBox(height: 20),
                   const Center(
                    child: Text(
                      "Foundation of the University of Calcutta ",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Text('The Court of Directors of the East India Company sent a despatch in July, 1854 to the Governor-General of India in Council, suggesting the establishment of the Universities of Calcutta, Madras and Bombay.In pursuance of that despatch, the University of Calcutta was founded on JANUARY 24, 1857.The University adopted in the first instance, the pattern of the University of London and gradually introduced modifications in its constitution',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 16, color:Colors.black)
                  ), 
                  const SizedBox(height: 20) ,
                  Image.asset('assets/back.jpg',
                  fit: BoxFit.contain,)
                ],
              ),
            ),
             const SizedBox(height: 30),
            Container(
              color: Colors.blueGrey[900],
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Follow Us",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  // const SizedBox(height: 10),
                  // const Text(
                  //   "Calcutta University, Kolkata, West Bengal",
                  //   style: TextStyle(color: Colors.white, fontSize: 14),
                  // ),
                  // const SizedBox(height: 10),
                  // const Text(
                  //   "Phone: +91 33 2241 0071",
                  //   style: TextStyle(color: Colors.white, fontSize: 14),
                  // ),
                  // const SizedBox(height: 10),
                  // const Text(
                  //   "Email: info@caluniv.ac.in",
                  //   style: TextStyle(color: Colors.white, fontSize: 14),
                  // ),
                  const SizedBox(height: 10),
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
            
             // Spacer between boxes and other content
  //         ],
  //       ),
  //     ),
  //   );
  // }
  

  Widget _buildBoxWithBullets({required String title, required List<String> bulletPoints}) {
    return Container(
      width: 320,
      height: 210,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title of the box
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          // Bullet points inside the box
          ...bulletPoints.map(
            (point) => Row(
              children: [
                const Icon(Icons.circle, size: 8, color: Colors.black), // Bullet icon
                const SizedBox(width: 4),
                Expanded(child: Text(point, style: const TextStyle(fontSize: 14))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
