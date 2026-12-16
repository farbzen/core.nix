{
  flake.nixosModules.fish = {
    programs = {
      fish.enable = true;
      yazi.enable = true;
      direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
