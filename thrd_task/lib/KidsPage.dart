import 'package:flutter/material.dart';
import 'package:thrd_task/WomenPage.dart';
import 'Homepage.dart';
import 'MenPage.dart';
import 'login.dart';
import 'AcountPage.dart';
import 'SettingsPage.dart';
import 'AboutPage.dart';

class KidsPage extends StatefulWidget {
  const KidsPage({super.key});

  @override
  State<KidsPage> createState() => _KidsPageState();
}

class _KidsPageState extends State<KidsPage> {
  final TextEditingController _searchController = TextEditingController();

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
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => Acountpage()));
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("الإعدادات"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
              },
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Me"),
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
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Kids Clothes",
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

              const SizedBox(height: 40),

              // ----------------  Products Grid ----------------
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 30,
                mainAxisSpacing: 100,

                children: [
                  productBox(
                    img: "assets/images/kid1.jpg",
                    title: "ملابس اولاد",
                    price: "90\$",
                    discount: "80\$",
                    desc: "ثوب (تفصيل صنعاني)+ جنبية",
                  ),

                  productBox(
                    img: "assets/images/kid2.jpg",
                    title: "ملابس ولادي",
                    price: "250\$",
                    desc: "ثوب (تفصيل صنعاني)+ جاكت ",
                  ),

                  productBox(
                    img: "assets/images/kid3.jpg",
                    title: "ملابس اولاد",
                    price: "59\$",
                    discount: "20\$",
                    desc: "سباعية + شال حضرمي + حزام",
                  ),

                  productBox(
                    img: "assets/images/girl2.jpg",
                    title: "فستان بناتي",
                    price: "86\$",
                    discount: "60\$",
                    desc: "فستان بالقماش الصنعاني التقليدي",
                  ),

                  productBox(
                    img: "assets/images/girl1.jpg",
                    title: "ملابس بنات",
                    price: "89\$",
                    discount: "40\$",
                    desc: "زنة صنعاني ( ثوب بناتي ) وشريط رأس",
                  ),

                  productBox(
                    img: "assets/images/kid4.jpg",
                    title: "ملابس ولادي",
                    price: "200\$",
                    desc: "سباعية + حبوة",
                  ),
                ],
              ),

              const SizedBox(height: 100),

              // ---------------- Return Button ----------------
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD1C4E9),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage()));
                },
                child: const Text(
                  "Go Back",
                  style: TextStyle(color: Colors.black),
                ),
              ),

              const SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- PRODUCT BOX WIDGET ----------------
  Widget productBox({
    required String img,
    required String title,
    required String price,
    String? discount,
    required String desc,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEBDCF3),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(10),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              img,
              height: 135,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 7),

          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),

          Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          const SizedBox(height: 5),

          discount != null
              ? Row(
                  children: [
                    Text(
                      discount,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                )
              : Text(
                  price,
                  style: const TextStyle(
                      fontSize: 15, color: Colors.black, fontWeight: FontWeight.bold),
                ),
        ],
      ),
    );
  }

  // ---------------- Chip Button ----------------
  Widget chipButton(BuildContext context, String title, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Chip(
        backgroundColor: const Color.fromARGB(255, 227, 196, 233),
        label: Text(title, style: const TextStyle(color: Colors.black)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
}