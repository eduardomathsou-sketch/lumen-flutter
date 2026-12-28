// ignore_for_file: avoid_web_libraries_in_flutter
import 'package:web/web.dart' as web;

Future<bool> openExternal(String url) async {
  web.window.open(url, '_blank', 'noopener,noreferrer');
  return true;
}
