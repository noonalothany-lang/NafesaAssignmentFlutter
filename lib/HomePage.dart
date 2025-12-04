import 'package:flutter/material.dart';
import 'package:textfield_task1/SecondPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _first = TextEditingController();
  final TextEditingController _second = TextEditingController();

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _copy() {
    setState(() {
      _second.text = _first.text;
    });
  }

  void _goToSecond() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(textFromFirst: _first.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF00897B);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(" TextField"),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "إدخال نص ونسخه ثم عرضه",
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                "الحقل الأول",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),

              TextField(
                controller: _first,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: "اكتب النص هنا",
                  hintTextDirection: TextDirection.rtl,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.input),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: primary),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                "الحقل الثاني ",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),

              TextField(
                controller: _second,
                readOnly: true,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: "النص المنسوخ سيظهر هنا",
                  hintTextDirection: TextDirection.rtl,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.visibility_outlined),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _copy,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("نسخ"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _goToSecond,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: primary),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "صفحة العرض",
                        style: TextStyle(color: primary),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
