import 'package:flutter/material.dart';
import 'Homepage.dart';
import 'AboutPage.dart';
import 'AcountPage.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;
  bool location = false;
  bool saveData = false;

  bool bluetooth = false;
  bool wifi = true;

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
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Me"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AboutPage())),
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
          "الإعدادات",
          style: TextStyle(
            color: Colors.black,
            fontSize: 21,
          ),
        ),
      ),

      // ---------------- Body ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sectionTitle("عام"),

              settingSwitch(
                icon: Icons.dark_mode,
                title: "الوضع الليلي",
                value: darkMode,
                onChanged: (v) => setState(() => darkMode = v),
              ),

              settingSwitch(
                icon: Icons.notifications,
                title: "الإشعارات",
                value: notifications,
                onChanged: (v) => setState(() => notifications = v),
              ),

              settingSwitch(
                icon: Icons.location_on,
                title: "خدمات الموقع",
                value: location,
                onChanged: (v) => setState(() => location = v),
              ),

              const SizedBox(height: 25),

              sectionTitle("الشبكة"),

              settingSwitch(
                icon: Icons.wifi,
                title: "الواي فاي",
                value: wifi,
                onChanged: (v) => setState(() => wifi = v),
              ),

              settingSwitch(
                icon: Icons.bluetooth,
                title: "البلوتوث",
                value: bluetooth,
                onChanged: (v) => setState(() => bluetooth = v),
              ),

              const SizedBox(height: 25),

              sectionTitle("خيارات إضافية"),

              settingCheck(
                icon: Icons.savings,
                title: "توفير البيانات",
                value: saveData,
                onChanged: (v) => setState(() => saveData = v!),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------- Section Title -------------------
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ------------------- Switch Setting Row -------------------
  Widget settingSwitch({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEBDCF3),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Switch(
            activeColor: Colors.deepPurple,
            value: value,
            onChanged: onChanged,
          ),

          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Icon(icon, color: Colors.black87, size: 24),
        ],
      ),
    );
  }

  // ------------------- Checkbox Setting Row -------------------
  Widget settingCheck({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEBDCF3),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Checkbox(
            activeColor: Colors.deepPurple,
            value: value,
            onChanged: onChanged,
          ),

          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Icon(icon, color: Colors.black87, size: 24),
        ],
      ),
    );
  }
}
