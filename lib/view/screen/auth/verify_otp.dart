
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../utils/style.dart';
import '../../widget/custom_text_style/custom_text_style.dart';

import 'new_passwo_setup.dart';



class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key, });

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {

  final TextEditingController _tEcPin = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.greenAccent,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 80),
            Text("6-digit code", style: CustomTextStyle.TileFirstText),
            const SizedBox(height: 8),
            Text(
                "Please enter the code we've sent to michelle.rivera@example.com",
                style: CustomTextStyle.TileSecondText),
            const SizedBox(height: 44),

        PinCodeTextField(focusNode: FocusNode(),
          boxShadows: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 5,
              blurRadius: 10,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
          obscureText: false,
          obscuringCharacter: '•',
          appContext: context,
          length: 6,
          animationType: AnimationType.fade,
          pinTheme: PinTheme(
            inActiveBoxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                spreadRadius: 5,
                blurRadius: 10,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
            activeBoxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                spreadRadius: 5,
                blurRadius: 10,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
              activeColor: colorWhite,
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(5),
              fieldHeight: MediaQuery.sizeOf(context).width / 9,
              fieldWidth: MediaQuery.sizeOf(context).width / 9,
              activeFillColor: colorWhite,
              selectedFillColor:colorWhite,
              selectedColor: Colors.grey.shade200,
              inactiveColor:Colors.grey.shade200,
              inactiveFillColor: colorWhite),
          animationDuration: const Duration(milliseconds: 300),
          backgroundColor: Colors.transparent,
          keyboardType: TextInputType.number,
          enableActiveFill: true,
          controller: _tEcPin,
          onCompleted: (v) {},),

            const SizedBox(height: 44),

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
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NewPasswordSetup()));
                },
                child: Text("Confirm",style: CustomTextStyle.ButtonTexttile),
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    super.dispose();
    _tEcPin.dispose();
  }
}
