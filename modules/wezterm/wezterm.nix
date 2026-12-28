{ config, pkgs, ... }:
{
  programs.wezterm = {
    enable = true;
    # ponytail: clang 23 errors on vendored cairo's pointer types; drop when nixpkgs fixes wezterm.
    package = pkgs.wezterm.overrideAttrs (old: {
      env = (old.env or { }) // {
        NIX_CFLAGS_COMPILE = toString (old.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=incompatible-pointer-types";
      };
    });
    enableZshIntegration = true;
    enableBashIntegration = true;
    extraConfig = ''
      local fish_path = "${config.programs.fish.package}/bin/fish"
    '' + builtins.readFile ./wezterm.lua;
  };
  programs.vscode.profiles.default.userSettings = {
    "terminal.external.osxExec" = "WezTerm.app";
  };
}
