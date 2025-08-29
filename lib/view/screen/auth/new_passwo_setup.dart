
import 'package:flutter/material.dart';

import '../../widget/custom_text_style/custom_text_style.dart';
import '../../../utils/style.dart';



class NewPasswordSetup extends StatefulWidget {
  const NewPasswordSetup({Key? key}) : super(key: key);

  @override
  State<NewPasswordSetup> createState() => _NewPasswordSetupState();
}

class _NewPasswordSetupState extends State<NewPasswordSetup> {

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  bool isLoading = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 80),
            Text("Set Your New Password", style: CustomTextStyle.TileFirstText),
            const SizedBox(height: 8),
            Text(
                "Create a secure password to protect your account and get started seamlessly!",
                style: CustomTextStyle.TileSecondText),
            const SizedBox(height: 24),
            // Email Label
            Text("Password", style: CustomTextStyle.TextFieldTitle),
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

            const SizedBox(height: 24),
            // Email Label
            Text("New Confirm password", style: CustomTextStyle.TextFieldTitle),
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
                  controller: confirmPasswordController,
                  obscureText: obscureConfirmPassword,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: '••••••••',
                    hintStyle:CustomTextStyle.TileHintText,
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                        color: const Color(0xFF6B7280),
                      ),
                      onPressed: () {
                        setState(() {
                          obscureConfirmPassword = !obscureConfirmPassword;
                        });
                      },
                    ),
                  ),
                ),
              ),
            ),

          //  const SizedBox(height: 20),
           // Center(child: CircularProgressIndicator()),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF84C000),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: (){},
                child: Text(
                  "Continue",
                  style: CustomTextStyle.ButtonTexttile
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}