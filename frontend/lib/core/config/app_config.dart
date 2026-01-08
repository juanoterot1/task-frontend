import 'dart:io';

import 'package:flutter/foundation.dart';

class AppConfig {
  static String get baseUrl {
    const env = String.fromEnvironment('BASE_URL');
    if (env.isNotEmpty) {
      return env;
    }
    return _defaultBaseUrl;
  }

  static String get _defaultBaseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    }
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    }
    return 'http://localhost:3000';
  }
}
