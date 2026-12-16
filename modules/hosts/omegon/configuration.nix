{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.omegon = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      self.nixosModules.base
      self.nixosModules.bootEfi
      self.nixosModules.desktopHyprlandDux
      self.nixosModules.steam
      self.nixosModules.openVPNTzeentch
      self.nixosModules.openVPNNurgle
      self.nixosModules.wireguardTerra

      ./_disko-config.nix

      (
        {pkgs, ...}: {
          networking.hostName = "omegon";
          hardware.facter.reportPath = ./facter.json;
          environment.systemPackages = with pkgs; [
            remmina
            seafile-client
            teamspeak6-client
            teams-for-linux
            thunderbird
            tpm2-tss
          ];

          virtualisation.docker.enable = true;
          services = {
            logind.settings.Login.HandleLidSwitch = "ignore";
            openssh = {
              ports = [8022];
              openFirewall = false;
            };
          };
        }
      )
    ];
  };
}
