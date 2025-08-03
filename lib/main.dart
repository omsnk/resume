import 'package:flutter/material.dart'; // Import ไลบรารี Material ของ Flutter
import 'package:google_fonts/google_fonts.dart';

void main() {
  // จุดเริ่มต้นของแอป Flutter
  runApp(MaterialApp(home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // ภายในเมธอด build ของ MyHomePage
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume'),
        centerTitle: true,
        titleTextStyle: GoogleFonts.prompt(
          fontSize: 25,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor: Colors.green.shade400,
      ),
      body: Padding(
        // เพิ่ม Padding รอบ Column
        padding: const EdgeInsets.all(16),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          //crossAxisAlignment: CrossAxisAlignment.,
          children: <Widget>[
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(80),
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                'assets/images/me.jpg',
                height: 120,
                fit: BoxFit.fitHeight,
                errorBuilder: (context, error, stackTrace) {
                  return const Text(
                    'เกิดข้อผิดพลาดในการโหลด asset',
                    style: TextStyle(color: Colors.red),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'ศุภนิดา งามเขียว',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(
                fontSize: 32,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home, size: 20),
                const SizedBox(width: 7),
                Text(
                  'ภูมิลำเนา : จังหวัดแพร่',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.prompt(fontSize: 22),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              'งานอดิเรก',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'อ่านหนังสือ 📚 ฟังเพลง 🎶 เล่นเกม 🎮',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(fontSize: 20),
            ),
            const SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school, size: 20, color: Colors.blue.shade700),
                const SizedBox(width: 8),
                Text(
                  'ประวัติการศึกษา',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.prompt(
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                    color: Colors.blue.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'ประถมศึกษา',
              textAlign: TextAlign.left,
              style: GoogleFonts.prompt(
                fontSize: 20,
                color: Colors.green.shade800,
              ),
            ),
            Text(
              ' - โรงเรียนเด่นไชยวิทยา ปีการศึกษา 2559',
              textAlign: TextAlign.left,
              style: GoogleFonts.prompt(
                fontSize: 18,
                color: Colors.green.shade800,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'มัธยมศึกษาตอนต้น',
              textAlign: TextAlign.left,
              style: GoogleFonts.prompt(
                fontSize: 20,
                color: Colors.orange.shade900,
              ),
            ),
            Text(
              ' - โรงเรียนเด่นไชยวิทยา ปีการศึกษา 2562',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(
                fontSize: 18,
                color: Colors.orange.shade900,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'มัธยมศึกษาปลาย',
              textAlign: TextAlign.left,
              style: GoogleFonts.prompt(
                fontSize: 20,
                color: Colors.red.shade900,
              ),
            ),
            Text(
              ' - โรงเรียนพิริยาลัย ปีการศึกษา 2565',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(
                fontSize: 18,
                color: Colors.red.shade900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
