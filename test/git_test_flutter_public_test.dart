import 'package:flutter_test/flutter_test.dart';
import 'package:git_test_flutter_public/git_test_flutter_public.dart';
import 'package:git_test_flutter_public/git_test_flutter_public_platform_interface.dart';
import 'package:git_test_flutter_public/git_test_flutter_public_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockGitTestFlutterPublicPlatform
    with MockPlatformInterfaceMixin
    implements GitTestFlutterPublicPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final GitTestFlutterPublicPlatform initialPlatform = GitTestFlutterPublicPlatform.instance;

  test('$MethodChannelGitTestFlutterPublic is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelGitTestFlutterPublic>());
  });

  test('getPlatformVersion', () async {
    GitTestFlutterPublic gitTestFlutterPublicPlugin = GitTestFlutterPublic();
    MockGitTestFlutterPublicPlatform fakePlatform = MockGitTestFlutterPublicPlatform();
    GitTestFlutterPublicPlatform.instance = fakePlatform;

    expect(await gitTestFlutterPublicPlugin.getPlatformVersion(), '42');
  });
}
