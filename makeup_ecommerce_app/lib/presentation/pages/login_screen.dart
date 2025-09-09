import 'package:flutter/material.dart';
import 'package:tag_app/presentation/widgets/custom_elevated_button.dart';
import 'package:tag_app/presentation/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 400,
            decoration: BoxDecoration(
              color: Color(0xFFF56c77),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(1000),
              ),
            ),
            //child: Image.asset('assets/images/logo1.png'),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Form(
              child: Column(
                children: [
                  CustomTextField(name: 'Email', icon: Icons.email_outlined),
                  SizedBox(height: 35),
                  CustomTextField(name: 'Password', icon: Icons.visibility),
                  SizedBox(height: 10),
              
                  Row(
                    children: [
                      Spacer(),
                      Text(
                        'Forgot Password?     ',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 35),
                  CustomElevatedButton(name: 'LOG IN'),
                  SizedBox(height: 35),
                  CustomElevatedButton(name: ' GEST LOG IN'),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Dont have an account?   ',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color(0xffffc107),
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
