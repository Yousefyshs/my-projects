import 'package:cv/auth_service.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  final nameCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final depCtrl = TextEditingController();

  final auth = AuthService();

  void save(BuildContext context) async {
    await auth.save(nameCtrl.text, passCtrl.text, depCtrl.text);
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✔ تم تسجيل المستخدم بنجاح")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Password")),
            TextField(controller: depCtrl, decoration: InputDecoration(labelText: "Department")),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: () => save(context),
                child: Text("Save")
            ),
          ],
        ),
      ),
    );
  }
}
