import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE91E63);
    const Color softPink = Color(0xFFFFF0F7);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            const CircleAvatar(
              radius: 40,
              backgroundColor: primaryColor,
              child: Icon(Icons.person, size: 42, color: Colors.white),
            ),

            const SizedBox(height: 10),

            const Text(
              'حساب المستخدم',
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            const SizedBox(height: 20),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.badge_outlined),
                    title: Text('الاسم', textDirection: TextDirection.rtl),
                    subtitle: Text(
                      'نفيسة ربيع',
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.school_outlined),
                    title: Text(
                      'نوع المستخدم',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: Text('طالبة', textDirection: TextDirection.rtl),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.verified_user_outlined),
                    title: Text(
                      'حالة الحساب',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: Text('نشط ', textDirection: TextDirection.rtl),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Card(
              color: softPink,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.settings_outlined, color: primaryColor),
                title: Text('إعدادات الحساب', textDirection: TextDirection.rtl),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: primaryColor),
                label: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(color: primaryColor),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
