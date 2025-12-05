import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _autoSync = false;
  late bool _darkMode;

  @override
  void initState() {
    super.initState();
    _darkMode = widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4AA3A2);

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
                  colors: [Color(0xFF4AA3A2), Color(0xFF6BC7C4)],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'إعدادات التطبيق ⚙️',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'يمكنك التحكم في الإشعارات والمزامنة والمظهر من هنا.',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _notifications,
                    onChanged: (v) {
                      setState(() => _notifications = v);
                    },
                    secondary: const Icon(Icons.notifications_none),
                    title: const Text(
                      'الإشعارات',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: const Text(
                      'تشغيل أو إيقاف تنبيهات التطبيق ',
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
                    value: _autoSync,
                    onChanged: (v) {
                      setState(() => _autoSync = v);
                    },
                    secondary: const Icon(Icons.sync),
                    title: const Text(
                      'مزامنة تلقائية',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: const Text(
                      'تحديث البيانات تلقائياً (عرض فقط)',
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
                    value: _darkMode,
                    onChanged: (v) {
                      setState(() => _darkMode = v);
                      widget.onThemeChanged(v);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            v
                                ? 'تم تفعيل الوضع الليلي على مستوى التطبيق بالكامل 🌙'
                                : 'تم إلغاء الوضع الليلي والعودة للوضع الفاتح ☀️',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    secondary: const Icon(Icons.dark_mode_outlined),
                    title: const Text(
                      'الوضع الليلي',
                      textDirection: TextDirection.rtl,
                    ),
                    subtitle: const Text(
                      'تبديل مظهر التطبيق بين الفاتح والداكن.',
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
          ],
        ),
      ),
    );
  }
}
