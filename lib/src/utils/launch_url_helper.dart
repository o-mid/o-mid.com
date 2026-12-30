import 'package:easy_localization/easy_localization.dart';
import 'package:omid_site/src/localization/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchUrlHelper {
  LaunchUrlHelper._();

  static Future<void> launchURL(String url) async {
    try {
      final uri = Uri.parse(url);
      final resolved = uri.hasScheme ? uri : Uri.base.resolve(url);
      await launchUrl(resolved);
    } catch (e) {
      throw '${tr(LocaleKeys.openUrlError)} $url';
    }
  }
}
