import 'package:flutter/material.dart';
import 'Homepage.dart';
import 'SettingsPage.dart';
import 'AcountPage.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
              title: const Text("الصفحة الرئيسية"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HomePage())),
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text("الحساب"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Acountpage())),
            ),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("الإعدادات"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SettingsPage())),
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Me"),
              onTap: () => Navigator.pop(context),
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
          "About Me",
          style: TextStyle(color: Colors.black, fontSize: 22),
        ),
      ),

      // ---------------- Body ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // ---------------- App Icon ----------------
              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.store,
                  color: Colors.deepPurple,
                  size: 55,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Hadrmi Store",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Aryam And Nafesa",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 35),

              // ---------------- Info Box ----------------
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBDCF3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "عن التطبيق",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      "تطبيق حضرمي ستور هو منصة إلكترونية تهدف إلى توفير أفضل "
                      "خيارات الملابس النسائية والرجالية وملابس الأطفال "
                      "بأسعار مناسبة وجودة عالية. تم تصميمه ليكون سهل الاستخدام "
                      "ومناسب لجميع الفئات مع تجربة مستخدم سلسة وجذابة.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ---------------- Developer Box ----------------
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBDCF3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "فريق التطوير",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      "تم تطوير هذا التطبيق بواسطة فريق طلابي يهدف إلى "
                      "تقديم تجربة تسوق إلكترونية سهلة وعصرية مع التركيز "
                      "على الأداء والتصميم الجذاب.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
