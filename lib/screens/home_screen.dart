// ignore_for_file: unused_import

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/top_headlines_models.dart';
import 'package:news_app/screens/search_result_screen.dart';
import 'package:news_app/services/home_screen_services.dart';
import 'package:news_app/widget/article_card_widget.dart';
import 'package:news_app/widget/custom_category.dart';
import 'package:news_app/widget/icon_search_widget.dart';
import 'package:news_app/widget/top_headline.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70.h,
        backgroundColor: Color(0xffE9EEFA),
        title: Text(
          'Explore'.tr(),
          style: TextStyle(
            fontSize: 32.sp,
            fontWeight: FontWeight.w600,
            color: Color(0xff231F20),
          ),
        ),
        actions: [
          IconSearchWidget(),
          IconButton(
            onPressed: () {
              if (context.locale.languageCode == 'en') {
                context.setLocale(Locale('ar'));
              } else {
                context.setLocale(Locale('en'));
              }
            },
            icon: Icon(Icons.language),
          ),
        ],
      ),
      body: FutureBuilder(
        future: HomeScreenServices().getTopHeadlinesServices(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (asyncSnapshot.hasError) {
            return Center(child: Text('Error: ${asyncSnapshot.error}'));
          }
          if (asyncSnapshot.hasData) {
            TopHeadLinesModel topHeadlines =
                asyncSnapshot.data as TopHeadLinesModel;
            if (topHeadlines.articles == null ||
                topHeadlines.articles!.isEmpty) {
              return Center(child: Text('No articles found'));
            }
            return Column(
              children: [
                SizedBox(height: 10.h),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 25.w),
                  child: SizedBox(
                    height: 50.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      children: [
                        CustomCategory(
                          title: 'Travel'.tr(),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const SearchResultScreen(q: 'Travel'),
                              ),
                            );
                          },
                        ),
                        CustomCategory(
                          title: 'Technology '.tr(),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const SearchResultScreen(q: 'Technology '),
                              ),
                            );
                          },
                        ),
                        CustomCategory(
                          title: 'Business'.tr(),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const SearchResultScreen(q: 'Business'),
                              ),
                            );
                          },
                        ),
                        CustomCategory(
                          title: 'Entertainment'.tr(),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SearchResultScreen(
                                  q: 'Entertainment',
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                  child: Column(
                    children: [
                      TopHeadline(
                        title: topHeadlines.articles![0].title ?? '',
                        authername: topHeadlines.articles![0].author ?? '',
                        imageurl: topHeadlines.articles![0].urlToImage,
                        date: DateFormat('dd/MM/yyyy').format(
                          topHeadlines.articles![0].publishedAt ??
                              DateTime.now(),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.h),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 22.w),
                    child: ListView.builder(
                      itemCount: topHeadlines.articles!.length,
                      itemBuilder: (context, index) {
                        return ArticleCardWidget(
                          article: topHeadlines.articles![index],
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text('No data available'));
          }
        },
      ),
    );
  }
}
