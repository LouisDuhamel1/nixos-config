{ pkgs, inputs, ... }:

{
  home.packages = (with pkgs; [
    alacritty
    btop
    xed-editor
    netflix
    klavaro
    scrcpy
    fresh-editor
    vinegar
    nemo-with-extensions
    gimp
    libnotify
    android-tools
    ntfs3g
    deezer-desktop
    inotify-tools
    lsof
    fuse3
    fastfetch
    php
    easyeffects
    lmms
    fresh-editor
    udiskie
    virt-manager
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ]) ++ [
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
  };
}
