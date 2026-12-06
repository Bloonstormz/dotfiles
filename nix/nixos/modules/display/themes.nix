{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kdePackages.breeze-icons
    kdePackages.breeze-gtk
    bibata-cursors
  ];
}
