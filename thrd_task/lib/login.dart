import 'package:flutter/material.dart';
import 'Homepage.dart';
import 'WomenPage.dart';
import 'MenPage.dart';
import 'KidsPage.dart';
import 'AcountPage.dart';
import 'SettingsPage.dart';
import 'AboutPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  bool _passwordVisible = false; // متغير إظهار كلمة المرور

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),

      // ---------------- Drawer ----------------
      drawer: Drawer(
        backgroundColor: const Color(0xFFE1BEE7),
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
              title: const Text("الحساب"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Acountpage())),
            ),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("الإعدادات"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage())),
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Me"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutPage())),
            ),
          ],
        ),
      ),

      // ---------------- AppBar ----------------
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1C4E9),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Login",
          style: TextStyle(fontSize: 22, color: Colors.black),
        ),
      ),

      // ---------------- Body ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // -------- Chip Buttons (Women – Men – Kids – Login) -------
              Wrap(
                spacing: 5,
                children: [
                  chipButton(context, "Women", const WomenPage()),
                  chipButton(context, "Men", const MenPage()),
                  chipButton(context, "Kids", const KidsPage()),
                  chipButton(context, "Login", const LoginPage()),
                ],
              ),

              const SizedBox(height: 60),

              // ---------------- Email ----------------
              inputBox(
                controller: emailController,
                label: "Enter your email ",
                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 20),

              // ---------------- Username ----------------
              inputBox(
                controller: userController,
                label: "Enter user name ",
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 20),

              // ---------------- Password with eye icon ----------------
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBDCF3),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: TextField(
                  controller: passController,
                  obscureText: !_passwordVisible,
                  cursorColor: Colors.black,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    labelText: "Enter your password",
                    labelStyle: const TextStyle(color: Colors.black54),
                    icon: const Icon(Icons.lock_outline, color: Colors.black87),

                    // ---------- Eye Icon ----------
                    suffixIcon: IconButton(
                      icon: Icon(
                        _passwordVisible ? Icons.visibility : Icons.visibility_off,
                        color: Colors.black87,
                      ),
                      onPressed: () {
                        setState(() {
                          _passwordVisible = !_passwordVisible;
                        });
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // ---------------- Login Button ----------------
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD1C4E9),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage()));
                },
                child: const Text(
                  " Login",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Stylish Input Box ----------------
  Widget inputBox({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFEBDCF3),
        borderRadius: BorderRadius.circular(22),
      ),
      child: TextField(
        controller: controller,
        cursorColor: Colors.black,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54),
          icon: Icon(icon, color: Colors.black87),
        ),
      ),
    );
  }

  // ---------------- Chip Button Function ----------------
  Widget chipButton(BuildContext context, String title, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Chip(
        backgroundColor: const Color.fromARGB(255, 227, 196, 233),
        label: Text(title, style: const TextStyle(color: Colors.black)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
    );
  }
}