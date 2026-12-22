import 'package:flutter/material.dart';

void main() => runApp(const MarioApp());

class MarioApp extends StatelessWidget {
  const MarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mario Area Calc',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF7E6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE52521),
          primary: const Color(0xFFE52521),
          secondary: const Color(0xFF0055BF),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE52521),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFFBD000), width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE52521), width: 3),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนูหลัก ฟีลมาริโอ้
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SUPER AREA 🍄', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFFBD000),
                child: Icon(Icons.star_rounded, size: 52, color: Color(0xFFE52521)),
              ),
              const SizedBox(height: 12),
              const Text(
                'MENU ⭐',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFFE52521)),
              ),
              const Text(
                'เลือกด่านคำนวณพื้นที่',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.brown),
              ),
              const SizedBox(height: 30),
              // ปุ่มซ้าย-ขวา สไตล์มาริโอ้
              Row(
                children: [
                  // ปุ่มซ้าย: สามเหลี่ยม (ธีมสีแดง)
                  Expanded(
                    child: _MarioMenuCard(
                      title: 'สามเหลี่ยม 🔺',
                      subtitle: 'STAGE 1-1',
                      icon: Icons.change_history_rounded,
                      color: const Color(0xFFE52521),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Calculate1Page()),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // ปุ่มขวา: สี่เหลี่ยมคางหมู (ธีมสีน้ำเงิน)
                  Expanded(
                    child: _MarioMenuCard(
                      title: 'สี่เหลี่ยมคางหมู 🧱',
                      subtitle: 'STAGE 1-2',
                      icon: Icons.widgets_rounded,
                      color: const Color(0xFF0055BF),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Calculate2Page()),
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

// การ์ดปุ่มกดสไตล์มาริโอ้
class _MarioMenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MarioMenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFBD000), width: 4),
        boxShadow: const [
          BoxShadow(color: Colors.black26, offset: Offset(0, 6), blurRadius: 0),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFBD000),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 36, color: color),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    subtitle,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFBD000)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// หน้าคำนวณพื้นที่สามเหลี่ยม
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  final baseController = TextEditingController();
  final heightController = TextEditingController();
  double area = 0, base = 0, height = 0;

  void calculate() {
    setState(() {
      base = double.tryParse(baseController.text) ?? 0;
      height = double.tryParse(heightController.text) ?? 0;
      area = 0.5 * base * height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('STAGE 1-1: สามเหลี่ยม 🔺')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // บล็อกแสดงผลลัพธ์แบบบล็อกคำถามมาริโอ้
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFBD000),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.brown.shade800, width: 4),
                boxShadow: const [BoxShadow(color: Colors.black26, offset: Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Text('ฐาน $base ม.  |  สูง $height ม.',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const Divider(color: Colors.brown, thickness: 2, height: 20),
                  const Text('SCORE / AREA 🌟', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Color(0xFFE52521))),
                  const SizedBox(height: 4),
                  Text(
                    '${area.toStringAsFixed(2)} ตร.ม.',
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFFE52521)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: baseController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'ความยาวฐาน (เมตร)',
                prefixIcon: Icon(Icons.star_half_rounded, color: Color(0xFFE52521)),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: heightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'ความสูง (เมตร)',
                prefixIcon: Icon(Icons.workspace_premium_rounded, color: Color(0xFF0055BF)),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43B02A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Colors.green, width: 2),
                  ),
                  elevation: 4,
                ),
                onPressed: calculate,
                icon: const Icon(Icons.flash_on_rounded, size: 28),
                label: const Text('CALCULATE! 🚀', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// หน้าคำนวณพื้นที่สี่เหลี่ยมคางหมู
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  final side1Controller = TextEditingController();
  final side2Controller = TextEditingController();
  final heightController = TextEditingController();
  double area = 0, side1 = 0, side2 = 0, height = 0;

  void calculate() {
    setState(() {
      side1 = double.tryParse(side1Controller.text) ?? 0;
      side2 = double.tryParse(side2Controller.text) ?? 0;
      height = double.tryParse(heightController.text) ?? 0;
      area = (side1 + side2) / 2 * height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('STAGE 1-2: คางหมู 🧱'),
        backgroundColor: const Color(0xFF0055BF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // บล็อกแสดงผลลัพธ์
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFBD000),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.brown.shade800, width: 4),
                boxShadow: const [BoxShadow(color: Colors.black26, offset: Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Text('ด้าน $side1 ม.  |  ด้านหลัง $side2 ม.  |  สูง $height ม.',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                      textAlign: TextAlign.center),
                  const Divider(color: Colors.brown, thickness: 2, height: 20),
                  const Text('SCORE / AREA 🌟', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Color(0xFF0055BF))),
                  const SizedBox(height: 4),
                  Text(
                    '${area.toStringAsFixed(2)} ตร.ม.',
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFF0055BF)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: side1Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'ความยาวด้าน (เมตร)',
                prefixIcon: Icon(Icons.token_rounded, color: Color(0xFFE52521)),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: side2Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'ความยาวด้านหลัง (เมตร)',
                prefixIcon: Icon(Icons.extension_rounded, color: Color(0xFF0055BF)),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: heightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'ความสูง (เมตร)',
                prefixIcon: Icon(Icons.workspace_premium_rounded, color: Colors.deepOrange),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43B02A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Colors.green, width: 2),
                  ),
                  elevation: 4,
                ),
                onPressed: calculate,
                icon: const Icon(Icons.flash_on_rounded, size: 28),
                label: const Text('CALCULATE! 🚀', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
