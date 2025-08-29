
import 'package:flutter/material.dart';

import '../../../utils/apps_image.dart';
import '../../../utils/style.dart';
import '../../widget/custom_text_style/custom_text_style.dart';
import '../profile/edit_profile/edit_profile.dart';

class MyTasksPage extends StatelessWidget {
  const MyTasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Edit_Profile()),
                    );
                  },
                  child: Row(
                    children: [
                      SizedBox(
                        height: 44,
                        width: 44,
                        child: CircleAvatar(
                          backgroundImage: AssetImage(
                            ImagePath.homeScreenPp,
                          ), // replace with your asset
                        ),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello Mojahid',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colorBlack,
                            ),
                          ),
                          Text(
                            'Welcome to Task Manager ',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: colorBlack,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Section Title
                Text(
                  'My Tasks',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: colorBlack,
                  ),
                ),
                SizedBox(height: 12),
                _homeScreenContainer(
                  'Design Landing Page Header',
                  'Create a clean, responsive header section with logo, navigation links, and a clear call-to-action button.',
                ),
                SizedBox(height: 8),
                _homeScreenContainer(
                  'Develop Onboarding Screens',
                  'Design a 3-step onboarding flow to introduce users to core app features using illustrations and concise text...',
                ),
                SizedBox(height: 8),
                _homeScreenContainer(
                  'Organize Task Card Components',
                  'Create a clean, responsive header section with logo, navigation links, and a clear call-to-action button.',
                ),
                SizedBox(height: 8),
                _homeScreenContainer(
                  'Prepare Terms & Privacy Pages',
                  'Design a 3-step onboarding flow to introduce users to core app features using illustrations and concise text...',
                ),
                SizedBox(height: 8),
                _homeScreenContainer(
                  'Build Calendar View Layout',
                  'Create a clean, responsive header section with logo, navigation links, and a clear call-to-action button.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _homeScreenContainer(TileText, DescriptText) {
    return Container(
      height: 141,
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImagePath.homeScreenBg),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height: 26,
            width: 26,
            child: Image(
              image: AssetImage(ImagePath.homeScreenIcon),
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 8),
          Text(TileText, style: CustomTextStyle.TextFieldTitle),
          SizedBox(height: 6),
          Text(
            DescriptText,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: colorGrey,
            ),
          ),
        ],
      ),
    );
  }
}
