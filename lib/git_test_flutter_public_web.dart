// In order to *not* need this ignore, consider extracting the "web" version
// of your plugin as a separate package, instead of inlining it in the same
// package as the core of your plugin.
// ignore: avoid_web_libraries_in_flutter

import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:web/web.dart' as web;

import 'git_test_flutter_public_platform_interface.dart';

/// A web implementation of the GitTestFlutterPublicPlatform of the GitTestFlutterPublic plugin.
class GitTestFlutterPublicWeb extends GitTestFlutterPublicPlatform {
  /// Constructs a GitTestFlutterPublicWeb
  GitTestFlutterPublicWeb();

  static void registerWith(Registrar registrar) {
    GitTestFlutterPublicPlatform.instance = GitTestFlutterPublicWeb();
  }

  /// Returns a [String] containing the version of the platform.
  @override
  Future<String?> getPlatformVersion() async {
    final version = web.window.navigator.userAgent;
    return version;
  }
}
