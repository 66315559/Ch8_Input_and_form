import 'package:flutter/material.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String _savedEmail = '';
  String _savedPassword = '';

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  // ภายในเมธอด build ของ _LoginFormScreenState
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ฟอร์มล็อกอิน')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // เพิ่มวิดเจ็ต Form
          key: _formKey, // กำหนด key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // ยืดปุ่มทีหลัง
            // ภายใน Form -> Column -> ลิสต์ children
            children: <Widget>[
              const Text('กรุณาเข้าสู่ระบบ'),
              const SizedBox(height: 20),

              // ฟิลด์ Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  hintText: 'you@example.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                  // เพิ่มเส้นขอบ
                ),
                keyboardType: TextInputType.emailAddress,

                // ภายใน Email TextFormField
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนอีเมลของคุณ';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    // เพิ่มการตรวจสอบ . ด้วย
                    return 'กรุณาป้อนที่อยู่อีเมลที่ถูกต้อง';
                  }
                  return null; // คืนค่า null หากถูกต้อง
                }, // ภายใน Email TextFormField
                onSaved: (value) {
                  if (value != null) {
                    _savedEmail = value;
                  }
                },

                // Validator จะเพิ่มทีหลัง
                // onSaved จะเพิ่มทีหลัง
              ),
              const SizedBox(height: 15), // ตัวเว้นวรรค
              // ฟิลด์ Password
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'ป้อนรหัสผ่านของคุณ',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(), // เพิ่มเส้นขอบ
                ),
                obscureText: true, // ซ่อนข้อความรหัสผ่าน
                // Validator จะเพิ่มทีหลัง
                // onSaved จะเพิ่มทีหลัง

                // ภายใน Password TextFormField
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนรหัสผ่านของคุณ';
                  }
                  if (value.length < 6) {
                    return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                  }
                  return null; // คืนค่า null หากถูกต้อง
                }, // ภายใน Email TextFormField
                onSaved: (value) {
                  if (value != null) {
                    _savedPassword = value;
                  }
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // ภายใน ElevatedButton onPressed, ภายในบล็อก if(validate())
                  if (_formKey.currentState != null &&
                      _formKey.currentState!.validate()) {
                    _formKey.currentState!
                        .save(); // เรียก save เพื่อกระตุ้น onSaved

                    // แสดงข้อมูลที่บันทึกใน SnackBar (หรือพิมพ์ไปที่ console)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'ล็อกอินสำเร็จ! อีเมล: $_savedEmail, รหัสผ่าน: $_savedPassword',
                        ),
                      ),
                    );
                    print('อีเมลที่บันทึก: $_savedEmail');
                    print('รหัสผ่านที่บันทึก: $_savedPassword');
                  } else {
                    print('ข้อมูลไม่ถูกต้อง');
                  }
                },
                child: const Text('ล็อคอิน'),
              ),
              // ตัวเว้นวรรคก่อนปุ่ม
              // ปุ่ม Submit จะมาที่นี่
            ],
          ),
        ),
      ),
    );
  }
}
