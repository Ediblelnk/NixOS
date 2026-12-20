{...}: {
  # Enable the spicetify module
  programs.spicetify = {
    enable = true;
    theme = {
      name = "wal";
      src = ../links/.config/wal/spicetify/Pywal;
    };
    colorScheme = "wal";
  };
}
