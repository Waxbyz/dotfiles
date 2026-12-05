{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ./nvidia.nix
    ../common/base.nix
    ../common/users.nix
    ../common/boot.nix
    ../common/sops.nix
    ../common/cleanup.nix
  ];

  networking.hostName = "flerovium";
}