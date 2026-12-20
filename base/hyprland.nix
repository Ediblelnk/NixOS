{pkgs, ...}: {
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  environment.etc."tuigreet/config.toml".source = ../links/.config/tuigreet/config.toml;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "tuigreet --config /etc/tuigreet/config.toml --cmd 'uwsm start -e -D Hyprland hyprland.desktop'";
        user = "greeter";
      };
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };

  services.gnome.gnome-keyring.enable = true;
  security = {
    polkit.enable = true;
    pam.services.hyprlock = {};
    pam.services.login.enableGnomeKeyring = true;
  };

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  environment.sessionVariables = {
    SSH_AUTH_SOCK = "/run/user/1000/keyring/ssh";
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
    POLKIT_AUTH_AGENT = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
  };

  hardware.graphics.enable = true;

  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "Gruvbox-Dark";
        icon-theme = "Adwaita";
        font-name = "FiraCode Mono Medium 10.5";
        document-font-name = "FiraCode Mono Medium 10.5";
        monospace-font-name = "FiraCode Mono Medium 10.5";
      };
    }
  ];

  environment.systemPackages = with pkgs; [
    awww
    hyprpicker
    hyprlock
    hypridle
    hyprshot
    hyprpolkitagent # polkit agent for Hyprland
    xdg-desktop-portal
    xdg-desktop-portal-hyprland
    tuigreet
    pipewire
    wireplumber

    kitty # terminal emulator
    seahorse # GNOME keyring manager
    nautilus # file manager
    libadwaita # used for gnome theming
    rofi # application launcher
    waybar # status bar for Wayland
    quickshell
    kdePackages.qtdeclarative
    pywal # color scheme generator # wallpaper and theme manager

    libnotify # notification library
    swaynotificationcenter
    pavucontrol
    networkmanager

    fastfetch

    lf
    file
    poppler-utils

    killall # utility to kill processes
    brightnessctl # control screen brightness
    playerctl # media player control
    wl-clipboard # clipboard management for Wayland
    wev # Wayland event viewer

    adwaita-icon-theme # icon theme
    adwaita-qt # Qt integration for Adwaita theme
    adwaita-qt6 # Qt6 integration for Adwaita theme
    gnome-themes-extra # additional GNOME themes
    qt5.qtwayland # Qt Wayland support
    qt6.qmake # Qt6 build system
    qt6.qtwayland # Qt6 Wayland support

    # utilities for managing disks and USB devices
    udisks2
    gvfs
    usbutils
    udiskie
  ];
}
