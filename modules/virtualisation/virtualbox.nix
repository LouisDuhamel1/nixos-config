{ config, pkgs, ... }:

let
  primaryUser = "louis";
  # Exemple : utiliser un noyau LTS/stable uniquement pour le module VirtualBox si besoin
  vboxKernelPackages = pkgs.linuxPackages_latest;
in
{
  nixpkgs.config.allowUnfree = true;

  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
  };

  # Si le module de linuxPackages_latest est cassé, surchargez le paquet du module noyau :
  boot.extraModulePackages = [ vboxKernelPackages.virtualbox ];

  users.extraGroups.vboxusers.members = [ primaryUser ];
}
