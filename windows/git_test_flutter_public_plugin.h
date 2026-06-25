#ifndef FLUTTER_PLUGIN_GIT_TEST_FLUTTER_PUBLIC_PLUGIN_H_
#define FLUTTER_PLUGIN_GIT_TEST_FLUTTER_PUBLIC_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace git_test_flutter_public {

class GitTestFlutterPublicPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  GitTestFlutterPublicPlugin();

  virtual ~GitTestFlutterPublicPlugin();

  // Disallow copy and assign.
  GitTestFlutterPublicPlugin(const GitTestFlutterPublicPlugin&) = delete;
  GitTestFlutterPublicPlugin& operator=(const GitTestFlutterPublicPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace git_test_flutter_public

#endif  // FLUTTER_PLUGIN_GIT_TEST_FLUTTER_PUBLIC_PLUGIN_H_
