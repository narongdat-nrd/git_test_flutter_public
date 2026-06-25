
import 'git_test_flutter_public_platform_interface.dart';

class GitTestFlutterPublic {
  Future<String?> getPlatformVersion() {
    return GitTestFlutterPublicPlatform.instance.getPlatformVersion();
  }
  Future<void> sayHelloFromFlutter() async {
    print("helloWorld Flutter Public");
  }
}
