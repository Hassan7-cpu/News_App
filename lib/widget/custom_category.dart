import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCategory extends StatelessWidget {
  const CustomCategory({super.key, required this.title, required this.onTap});
  final String title;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 24.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0XFFE9EEFA),
            borderRadius: BorderRadius.circular(40.r),
          ),
          child: Text(
            title,
            style: TextStyle(fontSize: 14.sp, color: Color(0XFF231F20)),
          ),
        ),
      ),
    );
  }
}
