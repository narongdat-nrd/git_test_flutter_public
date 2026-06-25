import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'git_test_flutter_public_platform_interface.dart';

/// An implementation of [GitTestFlutterPublicPlatform] that uses method channels.
class MethodChannelGitTestFlutterPublic extends GitTestFlutterPublicPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('git_test_flutter_public');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
