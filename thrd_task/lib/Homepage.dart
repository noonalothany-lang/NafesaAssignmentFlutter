import 'package:flutter/material.dart';
import 'WomenPage.dart';
import 'MenPage.dart';
import 'kidsPage.dart';
import 'login.dart';
import 'AboutPage.dart';
import 'SettingsPage.dart';
import 'AcountPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5), // بنفسجي فاتح

      // ---------------- Drawer ----------------
      drawer: Drawer(
        backgroundColor: const Color(0xFFE1BEE7), // بنفسجي أفتح
        child: ListView(
          children: [
            const DrawerHeader(
              child: Center(
                child: Text(
                  "Hadrmi Store",
                  style: TextStyle(fontSize: 22, color: Colors.black),
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text("الحساب", style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => Acountpage()));
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("الإعدادات", style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
              },
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Me", style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => AboutPage()));
              },
            ),
          ],
        ),
      ),

      // ---------------- AppBar ----------------
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1C4E9),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Hadrmi Store",
          style: TextStyle(fontSize: 22, color: Colors.black),
        ),
      ),

      // ---------------- Body ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // ----------- 4 Buttons (Women – Men – Kids – Login) ----------
              Wrap(
                spacing: 5,
                children: [
                  chipButton(context, "Women", const WomenPage()),
                  chipButton(context, "Men", const MenPage()),
                  chipButton(context, "Kids", const KidsPage()),
                  chipButton(context, "Login", const LoginPage()),
                ],
              ),

              const SizedBox(height: 40),

              // ---------------- Search Bar ----------------
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFE1BEE7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.black54),
                    const SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.black),
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          hintText: "Search...",
                          hintStyle: const TextStyle(color: Colors.black45),
                          border: InputBorder.none,
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close, color: Colors.black),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {});
                                  })
                              : null,
                        ),
                        onChanged: (v) {
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),

              // ---------------- Image + Text (بدون Box) ----------------
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      "assets/images/man-hath1.jpg",
                      width: 120,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Hadrmi Store",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "High-quality modern clothing that suits all tastes.\nEnjoy a smooth shopping experience with excellent service.",
                          style: TextStyle(color: Colors.black87, height: 1.8),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 100),

              // ---------------- 3 Circle Images ----------------
              const Text(
                "للتواصل و الاستفسار\n",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  circleImage("assets/images/instagram.png"),
                  const SizedBox(width: 15),
                  circleImage("assets/images/facebook.png"),
                  const SizedBox(width: 15),
                  circleImage("assets/images/twitter.png"),
                ],
              ),
               
              const SizedBox(height: 30),

              const Text(
                "© 2025 Hadrami Store",
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------

  Widget chipButton(BuildContext context, String title, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Chip(
        backgroundColor: const Color.fromARGB(255, 227, 196, 233),
        label: Text(
          title,
          style: const TextStyle(color: Colors.black),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget circleImage(String path) {
    return CircleAvatar(
      radius: 14,
      backgroundImage: AssetImage(path),
    );
  }
}
