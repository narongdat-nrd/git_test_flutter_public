import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:git_test_flutter_public/git_test_flutter_public_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelGitTestFlutterPublic platform = MethodChannelGitTestFlutterPublic();
  const MethodChannel channel = MethodChannel('git_test_flutter_public');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}
