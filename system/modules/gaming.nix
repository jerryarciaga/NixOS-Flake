{ inputs, pkgs, ... }:

{

  # Install Steam
  programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
    gamemode.enable = true;
  };

  environment.systemPackages = with pkgs; [
    protonup-qt
  ];

  # Enable compatibility with game controllers
  services.udev.packages = with pkgs; [
    game-devices-udev-rules
  ];

  # Install An Anime Game Launcher
  nix.settings = inputs.aagl.nixConfig;
  programs.anime-game-launcher.enable = true;

}
