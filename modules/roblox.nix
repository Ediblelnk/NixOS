{pkgs, ...}: let
  roblox = pkgs.makeDesktopItem {
    name = "roblox";
    desktopName = "Roblox";
    exec = "flatpak run org.vinegarhq.Sober";
    categories = [ "Game" ];
  };
in {
  # depends upon https://wiki.nixos.org/wiki/Flatpak
  services.flatpak.enable = true;
  services.flatpak.packages = [
    "org.vinegarhq.Sober"
  ];

  environment.systemPackages = [ roblox ];
}
