import 'package:flutter/material.dart';
import 'package:hexagon/hexagon.dart';

import '../../../../../utils/apps_image.dart';
import '../../../../../utils/style.dart';
import '../../../../widget/custom_text_style/custom_text_style.dart';
import 'account_setting/account_setting.dart';

class My_Profile extends StatelessWidget {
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                     //  const SizedBox(width: 100),
                  Text(
                    'My ProFile',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: colorGreen,
                    ),
                  ),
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Account_Setting()),
                        );
                      }, icon: Icon(Icons.edit),color:colorGreen,)),
                ],
              ),
              SizedBox(height: 8,),
              HexagonWidget.pointy(
                height: 88,
                width: 80,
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
              SizedBox(height: 8,),
              Text('Mojahid',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color:colorBlack ),),
              SizedBox(height: 8,),
              _profileContainer(Icons.person_2_rounded,'Mojahid Islam',),
              SizedBox(height: 8,),
              _profileContainer(Icons.donut_large,'Samaltman@gmail.com',),
              SizedBox(height: 8,),
              _profileContainer(Icons.edit_location_rounded,'1234 Elm Street, Springfield, IL',),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileContainer(icon, text,
      ) {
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
                  Container(
                    height: 16,
                    width: 1.0,
                    color: Colors.green,
                  ),
                  SizedBox(width: 10),
                  Text(
                    text,
                    style: CustomTextStyle.ButtonUpText
                  ),
                ],
              ),
            ],
          ),
        );
  }
}