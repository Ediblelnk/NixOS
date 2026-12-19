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
    alejandra
  ];

  languages.nix.enable = true;
}
