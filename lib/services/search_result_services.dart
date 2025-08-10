import 'package:news_app/costant.dart';
import 'package:news_app/features/top_headlines_models.dart';
import 'package:news_app/networking/api_endpoint.dart';
import 'package:news_app/networking/api_helper.dart';

class SearchResultServices {
  Future<TopHeadLinesModel?> getSearchResultServices(String query) async {
    try {
      final response = await ApiHelper.getrequest(
        endpoint: ApiEndpoint.searchendpoint,
        query: {"apikey": Constant.apikey, "q": query, "language": "ar"},
      );

      if (response?.statusCode == 200) {
        return TopHeadLinesModel.fromJson(response!.data);
      }
    } catch (e) {
      // ignore: avoid_print
      print(e.toString());
    }
    return null;
  }
}
