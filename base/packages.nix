{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    neovim

    # LIBREOFFICE
    libreoffice-qt
    hunspell
    hunspellDicts.en_US

    brave
    signal-desktop
    obsidian

    # CHATS AND MUSIC
    discord
    # spotify -- this is done through a flake for spicetify
    musescore
    rhythmbox
    vlc
    zoom-us
    slack
    obs-studio
    cheese

    # GNOME APPS
    gnome-calculator
    gnome-system-monitor
    gnome-disk-utility
    gnome-power-manager
    gnome-font-viewer
    gnome-clocks
    evince

    # DEVELOPMENT
    github-desktop
    xdg-utils # used with github-desktop
    nixfmt
    libsecret
    pix

    # X11 libraries
    libx11
    libxrandr
    libxcursor
    libxrender
    mesa

    # COMMAND LINE TOOLS
    devenv
    just
    stow
    git
    fzf
    zip
    unzip
    tree
    zenity
    dialog
    gh
    bat
    cava
    bottom
    lsd
    powertop
    tldr
  ];
}
