
import 'package:flutter/material.dart';

import '../../../../../../../utils/style.dart';
import '../../../../../../widget/custom_text_style/custom_text_style.dart';



class Change_Password extends StatefulWidget {
  const Change_Password({Key? key}) : super(key: key);

  @override
  State<Change_Password> createState() => _Change_PasswordState();
}

class _Change_PasswordState extends State<Change_Password> {

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureNewPassword = true;
  bool obscureNewConfirmPassword = true;
  bool isLoading = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(height: 40,width: 40,
                      decoration: BoxDecoration(
                        color: colorWhite,
                        // borderRadius: BorderRadius.circular(30),
                        shape: BoxShape.circle,
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1A000000),
                            blurRadius: 24,
                            offset: Offset(1, 1),
                          )
                        ],
                      ),
                      child: IconButton(onPressed: (){
                        Navigator.pop(context);
                      }, icon: Icon(Icons.arrow_back_ios_new),color:colorGreen,)),
                  const SizedBox(width: 100),
                  Text(
                    'Change Password',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: colorBlack,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Email Label
              Text("Type Password", style: CustomTextStyle.TextFieldTitle),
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
              Text("New password", style: CustomTextStyle.TextFieldTitle),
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
                    controller: newPasswordController,
                    obscureText: obscureNewPassword,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '••••••••',
                      hintStyle:CustomTextStyle.TileHintText,
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscureNewPassword ? Icons.visibility_off : Icons.visibility,
                          color: const Color(0xFF6B7280),
                        ),
                        onPressed: () {
                          setState(() {
                            obscureNewPassword = !obscureNewPassword;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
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
                    obscureText: obscureNewConfirmPassword,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '••••••••',
                      hintStyle:CustomTextStyle.TileHintText,
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscureNewConfirmPassword ? Icons.visibility_off : Icons.visibility,
                          color: const Color(0xFF6B7280),
                        ),
                        onPressed: () {
                          setState(() {
                            obscureNewConfirmPassword = !obscureNewConfirmPassword;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
        
              //  const SizedBox(height: 20),
              // Center(child: CircularProgressIndicator()),
              const SizedBox(height: 20),
        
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
                      "Update",
                      style: CustomTextStyle.ButtonTexttile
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