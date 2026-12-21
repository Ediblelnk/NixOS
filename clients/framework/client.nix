{...}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/fprintd.nix
  ];
  networking.hostName = "framework";
}
