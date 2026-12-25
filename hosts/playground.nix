{ config, pkgs, ... }:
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
}
