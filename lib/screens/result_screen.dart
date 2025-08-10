import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/top_headlines_models.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            SizedBox(
              width: 430.w,
              height: 280.h,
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
            Positioned(
              top: 200.h,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                padding: EdgeInsets.only(left: 18.w, right: 18.w, top: 24.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          article.title ?? " ",
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Color(0XFF231F20),
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          "${article.author ?? ''} - ${DateFormat('dd/MM/yyyy').format(article.publishedAt ?? DateTime.now()) ?? ''}",
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ),
                      SizedBox(height: 25.h),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          article.description ?? " ",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Color(0XFF231F20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
