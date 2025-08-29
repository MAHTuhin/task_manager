
import 'dart:ui';

import 'package:flutter/material.dart';

import '../view/widget/custom_text_style/custom_text_style.dart';


//=============================== App Colors =================================//

      const colorFirstTitle=Color.fromRGBO(17, 24, 39, 1);
      const colorGrey=Color.fromRGBO(107, 114, 128, 1);
      const colorGreen=Color.fromRGBO(132, 192, 0, 1);
      const colorWhite=Color.fromRGBO(255, 255, 255, 1);
      const colorBlack=Color.fromRGBO(0, 0, 0, 1);


//======================== Background Image Design ===========================//

    Image  backgroundImage(contex){
       return Image.asset(
          'assets/images/bg_img.jpg',
              alignment: Alignment.center,
          width: MediaQuery.of(contex).size.width,
          height: MediaQuery.of(contex).size.height,
          fit: BoxFit.cover,
        );
      }

//========================== TextField Style =================================//

      InputDecoration AppInputDecoration(hint,){
          return InputDecoration(
              border: InputBorder.none,
              fillColor: colorWhite,
              filled: true,
              contentPadding: EdgeInsets.fromLTRB(20, 10, 10, 20),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: colorWhite,width: 0 )
              ),
              //labelText: labeltext,
              hintText: hint,
             hintStyle: CustomTextStyle.TileHintText
             // prefixIcon: icon,
             // suffixIcon: Icon(Icons.clear),
          );
      }

//========================= DropDownButton Style =============================//

      DecoratedBox AppDropDownStyle(child){
      return DecoratedBox(decoration: BoxDecoration(
        color: colorWhite,border: Border.all(color: colorWhite,width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
        child: Padding(padding: EdgeInsets.all(5),child: child,),
      );
      }

//=============================== App Button Style ===========================//

    ButtonStyle AppsButtonStyle(){
          return ElevatedButton.styleFrom(
            elevation: 1,
            padding: EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
          );
    }

//=============================== Success Button Style =======================//

    Ink SuccessButtonChild(ButtonText){
          return Ink(
            decoration: BoxDecoration(
              color: colorGreen,
              borderRadius: BorderRadius.circular(6)
            ),
            child: Container(
              height: 45,
              alignment: Alignment.center,
              child: Text(ButtonText,style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),),
            ),
          );
    }

//=============================== Text Button Style ==========================//

    Container TextButtonStyle(ButtonText){
          return Container(
            alignment: Alignment.center,
            height: 45,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),

            ),
            color: colorGreen,
            child: TextButton(onPressed: (){}, child: Text(ButtonText,style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colorWhite
            ),)),
          );
    }

//=============================== CustomButton ===============================//

     SizedBox Custom_Button(title){
          return SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF84C000),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.white,
                ),

              ),
            ),
          );
     }

//================================== Custom Container ========================//

Container CustomTextField(Text, hint){
      return Container(
        child: Column(
          children: [
            Text(Text,TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: colorFirstTitle,
            )),
            SizedBox(height: 8,),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Color(0xFFF7FFEF),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: colorWhite,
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
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    height: 22 / 16,
                    letterSpacing: -0.01,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}
