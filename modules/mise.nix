{ config, pkgs, ... }:

{
  programs.mise = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
  };

  # Also expose the shims in login shells, so tools installed with
  # `mise use -g` (e.g. claude) work outside interactive shells too.
  home.sessionPath = [ "$HOME/.local/share/mise/shims" ];
}
