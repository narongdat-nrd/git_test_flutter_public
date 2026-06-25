#include "include/git_test_flutter_public/git_test_flutter_public_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "git_test_flutter_public_plugin.h"

void GitTestFlutterPublicPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  git_test_flutter_public::GitTestFlutterPublicPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
