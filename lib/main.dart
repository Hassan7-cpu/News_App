import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/costant.dart';
import 'package:news_app/networking/api_helper.dart';
import 'package:news_app/screens/home_screen.dart';

void main() async {
  ApiHelper.initDio();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized(); // مهم جدًا
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations', // مكان ملفات الترجمة
      fallbackLocale: Locale('ar'),
      startLocale: Locale(Constant.local),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
          ),
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          home: child,
        );
      },
      child: const HomeScreen(),
    );
  }
}
