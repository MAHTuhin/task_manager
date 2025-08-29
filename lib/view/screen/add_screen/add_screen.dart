import 'package:flutter/material.dart';

import '../../../utils/style.dart';
import '../../widget/custom_text_style/custom_text_style.dart';

class AddTaskPage extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                    child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new),color:colorGreen,)),
                const SizedBox(width: 100),
                Text(
                  'Add Task',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text("Task Title",style: CustomTextStyle.TextFieldTitle),
            const SizedBox(height: 8),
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
                  controller: titleController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'e.g. Design Landing Page Header',
                    hintStyle: CustomTextStyle.TileHintText,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Description",style: CustomTextStyle.TextFieldTitle),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 100,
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
                  maxLines: 4,
                  controller: descriptionController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'e.g. Include logo, navigation, and CTA button with brand color',
                    hintStyle: CustomTextStyle.TileHintText,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: (){},
                child: Text(
                    "Save Task",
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
