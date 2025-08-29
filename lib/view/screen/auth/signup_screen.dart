

import 'package:flutter/material.dart';

import '../../../utils/style.dart';
import '../../widget/custom_text_style/custom_text_style.dart';
import '../home_screen/home_screen.dart';
import 'login_screen.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool agreeTerms = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              "Create Your Account",
              style: CustomTextStyle.TileFirstText
            ),
            const SizedBox(height: 8),
            Text(
              "Join Task Manager today — organize better, work smarter, and stay in control of your day.",
              style: CustomTextStyle.TileSecondText
            ),
            const SizedBox(height: 24),

            _buildTextField(label: "First Name", hint: "e.g. Kristin "),
            _buildTextField(label: "Last Name", hint: "e.g. Cooper"),
            _buildTextField(label: "Email Address", hint: "e.g. kristin.cooper@example.com"),
            _buildTextField(label: "Address", hint: "e.g. 1234 Elm Street, Springfield, IL"),

            _buildPasswordField(label: "PassWord", isConfirm: false),
            _buildPasswordField(label: "Confirm Password", isConfirm: true),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Checkbox(
                  side: const BorderSide(color:colorGreen, width: 2),
                  activeColor: colorGreen, // Background color when checked
                  value: agreeTerms,
                  onChanged: (val) => setState(() => agreeTerms = val!),
                ),
                Expanded(
                  child: Text(
                    "I agree to the Terms & Conditions and Privacy Policy.",
                    style: CustomTextStyle.CheckBoxText),
                ),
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
                Text(
                  "Already have an account?",
                  style: CustomTextStyle.ButtonUpText
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child:  Text(' Log In',style:CustomTextStyle.TextButtonGreen ,),
                )],
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyTasksPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:colorGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Text("Continue", style: CustomTextStyle.ButtonTexttile),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: CustomTextStyle.TextFieldTitle
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Color(0xFFF7FFEF),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 24,
                offset: Offset(1, 1),
              )
            ],
          ),
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: CustomTextStyle.TileHintText
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildPasswordField({required String label, required bool isConfirm}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style:CustomTextStyle.TextFieldTitle),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Color(0xFFF7FFEF),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 24,
                offset: Offset(1, 1),
              )
            ],
          ),
          child: TextField(
            obscureText: isConfirm ? obscureConfirmPassword : obscurePassword,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: InputBorder.none,
              hintText: "......",
              hintStyle: CustomTextStyle.TileHintText,
              suffixIcon: IconButton(
                icon: Icon(
                  (isConfirm ? obscureConfirmPassword : obscurePassword)
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Color(0xFF6B7280),
                ),
                onPressed: () {
                  setState(() {
                    if (isConfirm) {
                      obscureConfirmPassword = !obscureConfirmPassword;
                    } else {
                      obscurePassword = !obscurePassword;
                    }
                  });
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}



/*
void _navigateLogInScreen(BuildContext context) {
  Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (context) => LoginScreen()));
}
*/
