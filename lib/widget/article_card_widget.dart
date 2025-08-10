// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/top_headlines_models.dart';
import 'package:news_app/screens/result_screen.dart';

class ArticleCardWidget extends StatelessWidget {
  const ArticleCardWidget({super.key, required this.article});

  final Article article;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(article: article),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 14.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 238.w,
                  child: Text(
                    article.title ?? " ",
                    maxLines: 2,
                    style: TextStyle(fontSize: 16.sp, color: Color(0XFF231F20)),
                  ),
                ),
                SizedBox(height: 5.h),
                SizedBox(
                  width: 238.w,
                  child: Text(
                    "${article.author ?? ''} - ${article.publishedAt ?? ''}",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 75.w,
              height: 80.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      'https://th.bing.com/th/id/OIP.tPm3f0QYCguNcRH2ANHQ0QHaFZ?w=277&h=202&c=7&r=0&o=7&pid=1.7&rm=3',

                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
