import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'git_test_flutter_public_method_channel.dart';

abstract class GitTestFlutterPublicPlatform extends PlatformInterface {
  /// Constructs a GitTestFlutterPublicPlatform.
  GitTestFlutterPublicPlatform() : super(token: _token);

  static final Object _token = Object();

  static GitTestFlutterPublicPlatform _instance = MethodChannelGitTestFlutterPublic();

  /// The default instance of [GitTestFlutterPublicPlatform] to use.
  ///
  /// Defaults to [MethodChannelGitTestFlutterPublic].
  static GitTestFlutterPublicPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [GitTestFlutterPublicPlatform] when
  /// they register themselves.
  static set instance(GitTestFlutterPublicPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
