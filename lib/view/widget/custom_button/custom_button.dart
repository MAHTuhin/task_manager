import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    this.height = 44,
    this.width = double.infinity,
    required this.title,
    this.onTap,
    this.loading = false,
  }) : super(key: key);
  final double height;
  final double width;
  String title;
  VoidCallback? onTap;
  bool loading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.yellow,
        ),
        child: ElevatedButton(
          onPressed: () {},
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        //child: loading ? Center(child: CircularProgressIndicator(color: Colors.white,)) :Center(),
      ),
    );
  }
}
