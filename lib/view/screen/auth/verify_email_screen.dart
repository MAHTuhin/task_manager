
import 'package:flutter/material.dart';
import 'package:new_task_manager/view/screen/auth/verify_otp.dart';

import '../../widget/custom_text_style/custom_text_style.dart';
import '../../../utils/style.dart';




class VerifyEmail extends StatefulWidget {
  const VerifyEmail({Key? key}) : super(key: key);

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  final TextEditingController emailController = TextEditingController();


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
            Text("Verify Your Email", style: CustomTextStyle.TileFirstText),
            const SizedBox(height: 8),
            Text(
                "We'll send a verification code to this email to confirm your account.",
                style: CustomTextStyle.TileSecondText),
            const SizedBox(height: 32),
            // Email Label
            Text(
                "Email Address", style: CustomTextStyle.TextFieldTitle),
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
            const SizedBox(height: 44),
                SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:colorGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => VerifyOtp()));
                },
                child: Text(
                  "Send",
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