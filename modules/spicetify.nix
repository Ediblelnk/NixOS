{...}:
{
  # Enable the spicetify module
  programs.spicetify = {
    enable = true;
    theme = {
      name = "wal";
      src = ../.config/wal/spicetify/Pywal;
    };
    colorScheme = "wal";
  };
}
