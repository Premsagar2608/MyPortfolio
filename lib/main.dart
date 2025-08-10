import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


void main() {
  runApp(const PortfolioApp());

}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Portfolio',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
      ),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
  // Contact functions
  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: "ps643999@gmail.com",
      query: 'subject=Hello&body=I wanted to contact you',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Could not launch $emailUri';
    }
  }

  Future<void> _launchPhone() async {
    final Uri url = Uri(scheme: 'tel', path: "9981863663");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Portfolio"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("images/profile.jpg"),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Prem Sagar",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Flutter Developer | UI/UX DESIGNER",
                    style: TextStyle(fontSize: 16, color: Colors.grey,fontFamily: "font/Roboto-MediumItalic.ttf"),
                  ),
                  const SizedBox(height: 10),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.email, color: Colors.indigo),
                        onPressed: () => _launchEmail(),
                      ),
                      IconButton(
                        icon: const Icon(Icons.phone, color: Colors.green),
                        onPressed: () => _launchPhone(),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(height: 30),

            // Education Section
            sectionTitle("Education"),
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text("B.Tech in Computer Science"),
                subtitle: const Text("RGPV University (2022 - 2025)\nCGPA: 7.15"),
                leading: const Icon(Icons.school, color: Colors.indigo),
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text("DIPLOMA IN COMPUTER SCIENCE"),
                subtitle: const Text("RGPV University (2019 - 2022)\nCGPA: 7.67"),
                leading: const Icon(Icons.school, color: Colors.indigo),
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text("MP BOARD (12TH)"),
                subtitle: const Text("St. Sai School (2018 - 2019)\nPercentage: 60%"),
                leading: const Icon(Icons.book, color: Colors.orange),
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text("CBSE BOARD (10TH)"),
                subtitle: const Text("K.G.Children School (2016 - 2017)\nCGPA: 8.0"),
                leading: const Icon(Icons.book, color: Colors.orange),
              ),
            ),

            const Divider(height: 30),

            // Skills Section
            sectionTitle("Skills"),
            Wrap(
              spacing: 10,
              children: [
                Chip(label: Text("Flutter")),
                Chip(label: Text("Dart")),
                Chip(label: Text("Java")),
                Chip(label: Text("Kotlin")),
                Chip(label: Text("Firebase")),
              ],
            ),

            const Divider(height: 30),

    // Function to launch URLs


// Projects Section
    sectionTitle("Projects"),
    Card(
    child: ListTile(
    title: const Text("E-commerce App"),
    subtitle: const Text("A Flutter-based shopping app with payment gateway"),
    trailing: IconButton(
    icon: const Icon(Icons.open_in_new, color: Colors.blue),
    onPressed: () => _launchURL("https://github.com/YourUsername/EcommerceApp"),
    ),
    ),
    ),
    Card(
    child: ListTile(
    title: const Text("Portfolio Website"),
    subtitle: const Text("My personal responsive portfolio website"),
    trailing: IconButton(
    icon: const Icon(Icons.open_in_new, color: Colors.blue),
    onPressed: () => _launchURL("https://github.com/YourUsername/PortfolioWebsite"),
    ),
    ),
    ),

    Center(
            child: const Text(
              "Created By Prem Sagar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ),
          ],
        ),
      ),
    );
  }
}
