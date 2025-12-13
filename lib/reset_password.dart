import 'package:cv/auth_service.dart';
import 'package:flutter/material.dart';

class ResetPasswordPage extends StatelessWidget {
  final userCtrl = TextEditingController();
  final oldPassCtrl = TextEditingController();
  final newPassCtrl = TextEditingController();

  final auth = AuthService();

  void reset(BuildContext context) async {
    bool ok = await auth.checkValue(userCtrl.text, oldPassCtrl.text);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ البيانات غير صحيحة")));
      return;
    }

    await auth.updatePassword(userCtrl.text, newPassCtrl.text);

    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✔ تم تغيير كلمة المرور بنجاح")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reset Password")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: userCtrl, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: oldPassCtrl, decoration: InputDecoration(labelText: "Old Password")),
            TextField(controller: newPassCtrl, decoration: InputDecoration(labelText: "New Password")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () => reset(context), child: Text("Reset"))
          ],
        ),
      ),
    );
  }
}
