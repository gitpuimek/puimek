import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      title: 'Flutter Hello World',
      // Application theme data, you can set the colors for the application as
      // you want
      theme: ThemeData(
        // useMaterial3: false,
        primarySwatch: Colors.blue,
      ),
      // A widget which will be started on application startup
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;

  MyHomePage({super.key, required this.title});
  final _username = TextEditingController();
  final _password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white30,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'กรอกชื่อผู้ใช้งาน',
                style: TextStyle(
                  color: Color(0xff030202),
                  fontSize: 20,
                ),
              ),
              TextField(
                controller: _username,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'กรอกชื่อผู้ใช้ที่นี่',
                ),
              ),
              Text(
                'กรอกรหัสผู้ใช้งาน',
                style: TextStyle(
                  backgroundColor: Colors.lightGreen,
                  fontSize: 20,
                ),
              ),
              TextField(
                controller: _password,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'กรอกรหัส',
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    String user = _username.text;
                    String pass = _password.text;
                    print("ชื่อผู้ใช้: $user | รหัสผ่าน: $pass");
                  },
                  child: Text("เข้าสู่ระบบ"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
