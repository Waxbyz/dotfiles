{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../common/base.nix
    ../common/users.nix
    ../common/boot.nix
    ../common/sops.nix
    ../common/cleanup.nix
  ];

  networking.hostName = "technetium";

  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;
}
