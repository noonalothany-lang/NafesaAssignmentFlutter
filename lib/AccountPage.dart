import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4AA3A2);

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

            Chip(
              label: const Text('حساب شخصي', style: TextStyle(fontSize: 11)),
              backgroundColor: primaryColor.withOpacity(0.08),
              shape: StadiumBorder(
                side: BorderSide(color: primaryColor.withOpacity(0.3)),
              ),
            ),

            const SizedBox(height: 16),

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
                    subtitle: Text('نفيسة', textDirection: TextDirection.rtl),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.school_outlined),
                    title: Text(
                      'نوع المستخدم',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: Text(
                      'طالبة جامعية',
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('ملاحظة', textDirection: TextDirection.rtl),
                    subtitle: Text(
                      'هذه الصفحة لأغراض التدريب ',
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
