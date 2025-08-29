
import 'package:flutter/material.dart';
import 'package:hexagon/hexagon.dart';
import 'package:new_task_manager/view/screen/profile/profile_view/my_profile/my_profile.dart';

import '../../../utils/apps_image.dart';
import '../../widget/custom_text_style/custom_text_style.dart';


class Profile_Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 120,width: double.infinity,
                      decoration: BoxDecoration(
                        image:DecorationImage(image: AssetImage(ImagePath.profileScreenBg),
                          fit: BoxFit.cover,),
                        borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),bottomLeft: Radius.circular(8),)
                      ),
                    ),
                    Positioned(
                      bottom: -60,
                      child: HexagonWidget.pointy(
                       height: 110,
                        width: 100,
                        cornerRadius:16,color: Colors.black,
                        child: Container(height: 110,width: 100,alignment: Alignment.center,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(ImagePath.profileScreenPic,), // Or NetworkImage, FileImage, etc.
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 60,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8,),
                      GestureDetector(onTap: (){
                        Navigator.push(context,MaterialPageRoute(builder: (context) =>My_Profile()));
                      },
                          child: _profileContainer(Icons.person_2_rounded,'My ProFile',)),
                      SizedBox(height: 8,),
                      _profileContainer(Icons.donut_large,'Account Setting',),
                      SizedBox(height: 8,),
                      Text('More'),
                      SizedBox(height: 8,),
                      _profileContainer(Icons.quick_contacts_dialer_sharp,'Terms & Condition',),
                      SizedBox(height: 8,),
                      _profileContainer(Icons.privacy_tip_outlined,'Privacy policy',),
                      SizedBox(height: 8,),
                      _profileContainer(Icons.question_mark_outlined,'Help/Support',),
                      SizedBox(height: 8,),
                      _profileContainer(Icons.login_outlined,'Log Out',),
                    ],
                  ),
                ),
            
              ],
            ),
          ),
        )
    );
  }

  Widget _profileContainer(icon, text,) {
    return Container(
      padding: EdgeInsets.only(left: 16,right: 10,bottom: 10,top: 10),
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
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.green),
        ],
      ),
    );
  }
}