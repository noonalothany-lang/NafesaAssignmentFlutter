import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _wifiOnly = false;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE91E63);
    const Color softPink = Color(0xFFFFF0F7);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE91E63), Color(0xFFF48FB1)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'إعدادات التطبيق 🌸',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'تحكّم في الإشعارات، الاتصال، ومظهر التطبيق من هنا.',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),
            Text(
              'عام',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 6),

            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _notifications,
                    onChanged: (v) => setState(() => _notifications = v),
                    secondary: const Icon(
                      Icons.notifications_none,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'الإشعارات',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: const Text(
                      'تشغيل أو إيقاف تنبيهات التطبيق.',
                      textDirection: TextDirection.rtl,
                    ),
                    activeColor: primaryColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                  ),
                  const Divider(height: 0),
                  SwitchListTile(
                    value: _wifiOnly,
                    onChanged: (v) => setState(() => _wifiOnly = v),
                    secondary: const Icon(
                      Icons.wifi_tethering_outlined,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'استخدام الواي فاي فقط',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: const Text(
                      'تحديث البيانات عبر الواي فاي فقط ',
                      textDirection: TextDirection.rtl,
                    ),
                    activeColor: primaryColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Text(
              'المظهر',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 6),
            Card(
              color: softPink,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: SwitchListTile(
                value: _darkMode,
                onChanged: (v) {
                  setState(() => _darkMode = v);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        v ? 'تم تفعيل الوضع الليلي' : 'تم إلغاء الوضع الليلي.',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                secondary: const Icon(
                  Icons.dark_mode_outlined,
                  color: primaryColor,
                ),
                title: const Text(
                  'الوضع الليلي ',
                  textDirection: TextDirection.rtl,
                ),

                activeColor: primaryColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
