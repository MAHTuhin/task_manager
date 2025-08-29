import 'package:flutter/material.dart';
import 'package:hexagon/hexagon.dart';

import '../../../../utils/apps_image.dart';
import '../../../../utils/style.dart';
import '../../../widget/custom_text_style/custom_text_style.dart';

class Edit_Profile extends StatefulWidget {
  const Edit_Profile({super.key});

  @override
  State<Edit_Profile> createState() => _Edit_ProfileState();
}

class _Edit_ProfileState extends State<Edit_Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Edit Profile ',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: colorBlack,
          ),
        ) ,
        leading:  Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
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
        ),

      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 150,
                        width: 150,
                        child: CircleAvatar(
                          backgroundImage: AssetImage(
                            ImagePath.homeScreenPp,
                          ), // replace with your asset
                        ),
                      ),
                      Positioned(
                        bottom: -02,
                        right: 14,
                        child: SizedBox(
                          height: 32,
                          width: 32,
                          child: CircleAvatar(
                            backgroundImage: AssetImage(
                              ImagePath.cameraImage,
                            ), // replace with your asset
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildTextField(label: "First Name", hint: "e.g. Kristin "),
              _buildTextField(label: "Last Name", hint: "e.g. Cooper"),
              _buildTextField(
                label: "Email Address",
                hint: "e.g. kristin.cooper@example.com",
              ),
              _buildTextField(
                label: "Address",
                hint: "e.g. 1234 Elm Street, Springfield, IL",
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () => showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title:  Center(child: Text('Success')),
                      content:  ListBody(
                        children: <Widget>[
                          Text('The task has been updated successfully.'),
                        ],
                      ),
                      actions: <Widget>[
                        Center(
                          child: SizedBox(
                            height: 32,
                            width: 100,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context, 'OK'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorGreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: Text(
                                'OK',
                                style: CustomTextStyle.ButtonTexttile,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text("Update", style: CustomTextStyle.ButtonTexttile),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: CustomTextStyle.TextFieldTitle),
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
              ),
            ],
          ),
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: CustomTextStyle.TileHintText,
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
