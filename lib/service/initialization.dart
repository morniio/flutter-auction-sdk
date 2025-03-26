import '../model/language.dart';

class MorniService {
  static String? baseUrl;
  static String? token;

  static Language language = Language.ar;

  static void init(String url, String userToken, Language? lang) {

    baseUrl = url;
    token = userToken;
    if (lang != null) {
      language = lang;
    }
  }
}
