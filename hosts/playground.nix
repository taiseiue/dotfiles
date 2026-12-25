{ config, pkgs, lib, ... }:
{
  imports = [
    ../profiles/base.nix
    ../profiles/server-manage.nix
    ../profiles/cloud.nix
    ../profiles/media.nix
    ../modules/mise.nix

    # Languages
    ../profiles/go.nix
    ../profiles/cpp.nix
    ../profiles/nix.nix
    ../profiles/node.nix
    ../profiles/rust.nix
    ../profiles/python.nix
    ../profiles/csharp.nix
    ../profiles/zig.nix
    ../profiles/java.nix
  ];

  home.username = "taiseiue";
  home.homeDirectory = "/home/taiseiue";

  # Keep /bin/bash as the account shell, but hand interactive SSH
  # sessions over to fish. Non-interactive shells (scripts, scp,
  # remote commands) stay in bash, and the guard variable lets a
  # bash started from fish stay in bash.
  programs.bash.bashrcExtra = lib.mkAfter ''
    if [[ $- == *i* && -t 0 && -t 1 && -z "''${__PLAYGROUND_FISH:-}" ]] && command -v fish >/dev/null 2>&1; then
      export __PLAYGROUND_FISH=1
      exec fish --login
    fi
  '';
}
