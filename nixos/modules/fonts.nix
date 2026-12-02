{
  pkgs,
  ...
}:

let
  nf = pkgs.nerd-fonts;
in

{
  # Install fonts system-wide
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    roboto
    roboto-mono
    roboto-serif

    # Nerd fonts
    nf.code-new-roman
    nf.commit-mono
    nf.fantasque-sans-mono
    nf.jetbrains-mono
  ];

  # Set default font families for the entire system
  fonts = {
    enableDefaultPackages = true;
    fontconfig = {
      enable = true;
      # The Plasma module supplies serif, sans-serif and monospace (Noto, Hack).
      defaultFonts.emoji = [ "Noto Color Emoji" ];
    };
  };
}
