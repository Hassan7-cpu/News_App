import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/top_headlines_models.dart';
import 'package:news_app/services/search_result_services.dart';
import 'package:news_app/widget/article_card_widget.dart';

class SearchResultScreen extends StatelessWidget {
  const SearchResultScreen({super.key, required this.q});
  final String q;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Search Results'.tr(), // Use EasyLocalization to translate the title
          style: TextStyle(fontSize: 24.sp, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: SearchResultServices().getSearchResultServices(q),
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
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                  child: Text(
                    'Search Results'.tr(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  // Expanded هنا بيكون مباشر في الـ Column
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
