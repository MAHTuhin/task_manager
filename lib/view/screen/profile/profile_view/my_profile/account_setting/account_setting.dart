import 'package:flutter/material.dart';
import 'package:hexagon/hexagon.dart';

import '../../../../../../utils/style.dart';
import '../../../../../widget/custom_text_style/custom_text_style.dart';
import 'change_password/change_password.dart';

class Account_Setting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: colorWhite,
                      // borderRadius: BorderRadius.circular(30),
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 24,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back_ios_new),
                      color: colorGreen,
                    ),
                  ),
                  const SizedBox(width: 100),
                  Text(
                    'Account Setting',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: colorBlack,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Change_Password()),
                  );
                },
                child: _profileContainer(Icons.lock, 'Change Password'),
              ),
              SizedBox(height: 8),
              _profileContainer(Icons.person, 'Delete Account'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileContainer(icon, text) {
    return Container(
      padding: EdgeInsets.only(left: 16, right: 10, bottom: 10, top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              SizedBox(width: 10),
              Text(text, style: CustomTextStyle.ButtonUpText),
            ],
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: colorGreen),
        ],
      ),
    );
  }
}
