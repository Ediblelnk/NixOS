{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: {
  packages = with pkgs; [
    git
    nil
  ];

  languages.nix.enable = true;
}
