{...}: {
  # depends upon https://wiki.nixos.org/wiki/Flatpak
  services.flatpak.enable = true;
  services.flatpak.packages = [
    "org.vinegarhq.Sober"
  ];
}
