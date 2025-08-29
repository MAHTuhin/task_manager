
import 'package:flutter/material.dart';
import 'package:new_task_manager/view/screen/auth/signup_screen.dart';

import '../../widget/custom_text_style/custom_text_style.dart';
import '../../../utils/style.dart';

import '../navigation_screen/bottom_nav_screen.dart';



class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool rememberMe = false;
  bool obscurePassword = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              Text("Welcome Back!", style: CustomTextStyle.TileFirstText),
              const SizedBox(height: 8),
              Text(
                "Stay productive and take control of your tasks.",
                style: CustomTextStyle.TileSecondText),
              const SizedBox(height: 32),
              // Email Label
              Text(
                "Email Address",
                style: CustomTextStyle.TextFieldTitle),
              const SizedBox(height: 8),
              // Email Input
              Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7FFEF),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 24,
                      offset: Offset(1, 1),
                    )
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Center(
                  child: TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'michelle.rivera@example.com',
                      hintStyle: CustomTextStyle.TileHintText,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
               Text(
                "Password",
                style: CustomTextStyle.TextFieldTitle),
              const SizedBox(height: 8),

              // Password Input with show/hide toggle
              Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7FFEF),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 24,
                      offset: Offset(1, 1),
                    )
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Center(
                  child: TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '••••••••',
                      hintStyle:CustomTextStyle.TileHintText,
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscurePassword ? Icons.visibility_off : Icons.visibility,
                          color: const Color(0xFF6B7280),
                        ),
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              Row(

                children: [
                  Checkbox(
                    side: const BorderSide(color:colorGreen, width: 2),
                    activeColor: colorGreen, // Background color when checked
                    value: rememberMe,
                    onChanged: (value) => setState(() => rememberMe = value!),
                  ),
                   Text(
                    "Remember me",
                    style: CustomTextStyle.CheckBoxText
                  )
                ],
              ),

              const SizedBox(height: 16),
              Row(
                children: const [
                  Expanded(
                    child: Divider(
                      color: Color(0xFF64748B),
                      thickness: 1.5,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xFF0A0E23),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: Color(0xFF64748B),
                      thickness: 1.5,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text(
                    "Don’t have an account? ",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      color: Color(0xFF344054),
                    ),
                  ),
                  TextButton(
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xFF84C000),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BottomNavBar()),
                    );
                    },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF84C000),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),

                  child: Text(
                    "Log In",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.white,
                    ),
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
