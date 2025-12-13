import 'package:cv/auth_service.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'sign_up.dart';
import 'reset_password.dart';

class SignInPage extends StatefulWidget {
  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  final auth = AuthService();

  void login() async {
    final ok = await auth.checkValue(userCtrl.text, passCtrl.text);
    if (ok) {
      Navigator.push(context, MaterialPageRoute(
          builder: (_) => HomePage(username: userCtrl.text)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ خطأ في الاسم أو كلمة المرور")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign In")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: userCtrl, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passCtrl, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: login, child: Text("Sign In")),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => SignUpPage())),
              child: Text("Create Account"),
            ),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => ResetPasswordPage())),
              child: Text("Reset Password"),
            ),
          ],
        ),
      ),
    );
  }
}
