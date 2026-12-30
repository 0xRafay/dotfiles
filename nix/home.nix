{ ... }:

{

  imports = [ ./packages/default.nix ];

  home.username = "rafay";
  home.homeDirectory = "/home/rafay";

  home.stateVersion = "26.11";

  home.sessionVariables = {
    # EDITOR = "emacs";
  };
  programs.home-manager.enable = true;
}
