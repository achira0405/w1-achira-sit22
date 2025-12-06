import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: ("/"),
      routes: {
        "/" :(context) => const MyHomePage(),
        "/second"  : (context) => const SecondPage()
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Widget buildInfoItem(Color bgColor, IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 28, color: Colors.white),
          ),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              Text(value, style: TextStyle(fontSize: 15)),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ------------------ Header ------------------
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.blue),
              padding: EdgeInsets.symmetric(vertical: 25),
              child: Column(
                children: [
                  Text(
                    "ข้อมูลส่วนตัว",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 20),

                  // รูปโปรไฟล์
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(90),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        "https://i.pinimg.com/736x/0b/07/b4/0b07b484569b369cf89acfdcd78ddbdf.jpg",
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Achira Sangvijit",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "achira.sangvijit@e-tech.ac.th",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // ------------------ เนื้อหา ------------------
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "ข้อมูลส่วนตัว",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      buildInfoItem(
                        Colors.green.shade300,
                        Icons.phone,
                        "เบอร์โทรศัพท์",
                        "062-759-1212",
                      ),

                      buildInfoItem(
                        Colors.pink.shade300,
                        Icons.cake,
                        "วันเกิด",
                        "05 May 2006",
                      ),

                      buildInfoItem(
                        Colors.orange.shade300,
                        Icons.location_on,
                        "ที่อยู่",
                        "ชลบุรี",
                      ),

                      buildInfoItem(
                        Colors.deepPurple.shade300,
                        Icons.school,
                        "การศึกษา",
                        "วิทยาลัยเทคโนโลยีภาคตะวันออก (อี.เทค)",
                      ),

                      SizedBox(height: 25),

                      // ⭐⭐⭐ ปุ่มนี้คือปุ่มเดิมของคุณ! ⭐⭐⭐
                      Center(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context,"/second"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                horizontal: 80, vertical: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25)),
                          ),
                          child: Text("Change Page"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}


class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8EFF4),

      // ⭐ เพิ่ม AppBar + ปุ่ม Back ตรงนี้ ⭐
      appBar: AppBar(
        backgroundColor: Color(0xFFF8EFF4),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ------------------- ส่วนหัวโปรไฟล์ -------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.network(
                        "https://i.pinimg.com/736x/9a/ee/37/9aee37a75a743a3372b6609113e32c2d.jpg",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(width: 20),

                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          profileStat("5", "กำลังติดตาม"),
                          profileStat("828.1 K", "ผู้ติดตาม"),
                          profileStat("329.9 K", "ถูกใจและบันทึก"),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              Row(
                children: [
                  SizedBox(width: 20),
                  Text(
                    "Achira Sangvijit",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 5),
                  Icon(Icons.verified, color: Colors.blue, size: 22),
                ],
              ),

              Row(
                children: [
                  SizedBox(width: 20),
                  Text("achi888",
                      style: TextStyle(fontSize: 15, color: Colors.black54)),
                  Icon(Icons.keyboard_arrow_down_rounded)
                ],
              ),

              SizedBox(height: 15),

              // ------------------- ปุ่มติดตาม + แชร์ -------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "ติดตาม",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.share),
                    )
                  ],
                ),
              ),

              SizedBox(height: 20),

              // ------------------- รูป 2 ช่อง -------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 180,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                                "https://i.pinimg.com/736x/de/b6/3a/deb63a2a6c65391cef3a3cd87fc6b0c2.jpg"),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 180,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                                "https://i.pinimg.com/736x/f4/ad/77/f4ad770d7b678f128003abe635fb094a.jpg"),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // function แสดงตัวเลข (ตามภาพ)
  Widget profileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }
}