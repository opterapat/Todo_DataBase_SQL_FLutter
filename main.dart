import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Python API',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const AddUserPage(),
    );
  }
}

class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  // ตัวควบคุมการรับค่าจาก TextField
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  // ฟังก์ชันสำหรับส่งข้อมูลแบบ POST ไปยัง Server
  Future<void> _saveUser() async {
    // คำแนะนำ: หากใช้ Android Emulator ให้ใช้ 10.0.2.2 แทน localhost
    // หากใช้เครื่องจริง ให้เปลี่ยนเป็น IP ของคอมพิวเตอร์คุณ เช่น http://192.168.1.XX:5000/insert
    final url = Uri.parse('http://10.0.2.2:5000/insert');

    try {
      final response = await http.post(
        url,
        body: {
          "inputName": nameController.text,
          "inputEmail": emailController.text,
          "inputPhone": phoneController.text,
          "inputaddress": addressController.text,
        },
      );

      if (response.statusCode == 200) {
        // แสดงข้อความเมื่อบันทึกสำเร็จ
        _showDialog("สำเร็จ", "บันทึกข้อมูลเรียบร้อยแล้ว: ${response.body}");
        _clearForm();
      } else {
        _showDialog("เกิดข้อผิดพลาด", "สถานะ: ${response.statusCode}");
      }
    } catch (e) {
      _showDialog("ข้อผิดพลาดการเชื่อมต่อ", "ไม่สามารถติดต่อ Server ได้ ($e)");
    }
  }

  void _clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    addressController.clear();
  }

  void _showDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ตกลง"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      app_bar: AppBar(title: const Text("Add New User (API)")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Icon(Icons.person_add, size: 80, color: Colors.green),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveUser,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text(
                    "SAVE TO DATABASE",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}