import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/screens/search_result_screen.dart';
import 'package:news_app/widget/custom_text_form_feild.dart';

class IconSearchWidget extends StatefulWidget {
  const IconSearchWidget({super.key});

  @override
  State<IconSearchWidget> createState() => _IconSearchWidgetState();
}

class _IconSearchWidgetState extends State<IconSearchWidget> {
  bool isSearch = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        isSearch
            ? CustomTextFormField(
                hinttext: 'Search'.tr(),

                onFieldSubmitted: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchResultScreen(q: value),
                    ),
                  );
                },
              )
            : SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              isSearch = !isSearch;
            });
          },
          icon: Icon(Icons.search),
        ),
      ],
    );
  }
}
