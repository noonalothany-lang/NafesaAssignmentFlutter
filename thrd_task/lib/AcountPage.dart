import 'package:flutter/material.dart';
import 'Homepage.dart';
import 'SettingsPage.dart';
import 'AboutPage.dart';

class Acountpage extends StatefulWidget {
  const Acountpage({super.key});

  @override
  State<Acountpage> createState() => _AcountpageState();
}

class _AcountpageState extends State<Acountpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),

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
              title: const Text("الصفحة الرئيسية"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HomePage())),
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text("الحساب"),
              onTap: () => Navigator.pop(context),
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

      appBar: AppBar(
        backgroundColor: const Color(0xFFD1C4E9),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        title: const Text(
          "الحساب",
          style: TextStyle(color: Colors.black, fontSize: 22),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22.0),

          child: Column(
            children: [

              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                backgroundImage: const AssetImage("assets/images/user.png"),
              ),

              const SizedBox(height: 18),

              const Text(
                "Aryam and Nafesa",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "ArNaEmail@example.com",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBDCF3),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [
                    infoRow(
                      icon: Icons.email,
                      title: "البريد الإلكتروني",
                      value: "ArNaEmail@example.com",
                    ),

                    divider(),

                    infoRow(
                      icon: Icons.phone,
                      title: "رقم الهاتف",
                      value: "777000111",
                    ),

                    divider(),

                    infoRow(
                      icon: Icons.location_on,
                      title: "الموقع",
                      value: "اليمن - حضرموت",
                    ),

                    divider(),

                    infoRow(
                      icon: Icons.person,
                      title: "نوع الحساب",
                      value: "عميل",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 45),

              InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                    (route) => false,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.black26, width: 1),
                  ),
                  child: const Center(
                    child: Text(
                      "تسجيل الخروج",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // --------- Info Row (Icon Right + Text Left) ----------
  Widget infoRow({required IconData icon, required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          // النصوص: العنوان فوق + القيمة تحت
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // الأيقونة يمين
          Icon(icon, color: Colors.black, size: 26),
        ],
      ),
    );
  }

  Widget divider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      height: 1,
      color: Colors.black12,
    );
  }
}