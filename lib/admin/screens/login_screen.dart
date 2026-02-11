import 'package:events_planner/admin/widgets/my_button.dart';
import 'package:events_planner/admin/widgets/text_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Image.asset("assets/images/login_screen_pic.png"),
              SizedBox(height: 30),
              Text("WWLCOME BACK"),
              SizedBox(height: 30),
              MyTextField(
                hintText: "Email",
                obscureText: false,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 20),
              MyTextField(
                hintText: "Password",
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
              ),
              SizedBox(height: 90),
              MyButton(
                text: "Sign In",
                onPressed: () {},
                isOutlined: false,
                textColor: Colors.white,
              ),
              SizedBox(height: 10),
              MyButton(
                text: "Create new account",
                onPressed: () {},
                isOutlined: true,
                textColor: Color(0xFF274D76),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
