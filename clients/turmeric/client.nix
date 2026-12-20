{...}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nvidia.nix
    ../../modules/openrgb.nix
    ../../modules/roblox.nix
  ];
  networking.hostName = "turmeric";
}
