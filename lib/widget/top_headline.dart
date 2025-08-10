// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopHeadline extends StatelessWidget {
  TopHeadline({
    super.key,
    required this.title,
    required this.authername,
    required this.date,
    this.imageurl,
  });

  final String title;
  final String authername;
  final String date;
  String? imageurl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: CachedNetworkImage(
            imageUrl:
                imageurl ??
                'https://th.bing.com/th/id/OIP.tPm3f0QYCguNcRH2ANHQ0QHaFZ?w=277&h=202&c=7&r=0&o=7&pid=1.7&rm=3',
            width: double.infinity,
            height: 140.h,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          title,
          style: TextStyle(fontSize: 16.sp, color: Color(0XFF231F20)),
        ),
        SizedBox(height: 5.h),
        Text(
          "$authername · $date",
          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
        ),
      ],
    );
  }
}
