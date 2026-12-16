{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.base = {
    lib,
    config,
    pkgs,
    ...
  }: let
    inherit (lib) mkDefault;
  in {
    imports = [
      inputs.disko.nixosModules.disko
      inputs.nix-index-database.nixosModules.default
      inputs.nur.modules.nixos.default
      inputs.sops.nixosModules.sops

      self.nixosModules.fish
      self.nixosModules.keymapUsIntl
      self.nixosModules.localeDe
      self.nixosModules.neovim
      self.nixosModules.networkManager
      self.nixosModules.openVPN
      self.nixosModules.tmux
      self.nixosModules.userFarbzen
      self.nixosModules.userRoot
    ];

    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_zen;

    fileSystems."/home".neededForBoot = true;
    hardware = {
      bluetooth.enable = true;
      enableAllFirmware = true;
      facter.enable = true;
      usb-modeswitch.enable = true;
    };

    networking.hostName = mkDefault "nixos";
    nix = {
      channel.enable = false;

      settings = {
        auto-optimise-store = true;
        experimental-features = ["nix-command" "flakes"];
        trusted-users = ["@wheel"];
        extra-substituters = [
          "https://farbzen.cachix.org"
          "https://hyprland.cachix.org"
        ];
        extra-trusted-substituters = [
          "https://farbzen.cachix.org"
          "https://hyprland.cachix.org"
        ];
        extra-trusted-public-keys = [
          "farbzen.cachix.org-1:8KQga60LYPZVg0E4iKZgQhTmI5dV38Mb9iSuryp8BoY="
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        ];
      };

      gc = {
        automatic = true;
        dates = "daily";
        options = "--delete-older-than 3d";
      };
    };

    nixpkgs.config.allowUnfree = true;
    powerManagement.cpuFreqGovernor = "performance";
    programs.nix-ld.enable = true;
    services = {
      fwupd.enable = true;
      printing.enable = true;
    };

    security.sudo.wheelNeedsPassword = false;
    system.stateVersion = "24.05";

    environment.systemPackages = with pkgs; [
      appimage-run
      cachix
      comma
      curl
      devenv
      dig
      git
      gum
      herdr-core
      herdr-desktop
      jq
      killall
      lsof
      nh
      nixos-facter
      ntfs3g
      ntfsprogs-plus
      nurl
      sops
      unzip
      update-systemd-resolved
      wget
      zellij
      zip

      nur.repos.farbzen.hive
      nur.repos.farbzen.narf
    ];

    fonts.packages = with pkgs; [
      font-awesome
      fira-sans
      nerd-fonts.fira-code
      nerd-fonts.fira-mono
      nerd-fonts.hack
      nerd-fonts.jetbrains-mono
      nerd-fonts.sauce-code-pro
      nerd-fonts.space-mono
      nerd-fonts.roboto-mono
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
    ];
  };
}
