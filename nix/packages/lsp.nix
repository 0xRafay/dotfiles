{ pkgs, ... }:
{
  home.packages = with pkgs; [
    rumdl
    lua-language-server
    stylua
  ];
}
