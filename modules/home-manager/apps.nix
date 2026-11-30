{
  lib,
  pkgs,
  osConfig,
  ...
}: let
  apps = osConfig.iamkarasik.apps;
in {
  home.packages =
    [pkgs.deluge] ++ lib.optional apps.google-chrome.enable pkgs.google-chrome;
}
