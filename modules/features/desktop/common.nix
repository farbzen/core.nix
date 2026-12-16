{inputs, ...}: {
  flake.nixosModules.desktopCommon = {pkgs, ...}: {
    programs = {
      _1password.enable = true;
      _1password-gui.enable = true;
      google-chrome.enable = true;
    };

    nixpkgs.config.permittedInsecurePackages = ["mbedtls-3.6.1-unstable-2025-08-11"];

    security.rtkit.enable = true;

    services = {
      blueman.enable = true;
      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      power-profiles-daemon.enable = true;
      pulseaudio.enable = false;
      upower.enable = true;
    };

    environment = {
      etc."1password/custom_allowed_browsers" = {
        text = "zen";
        mode = "0755";
      };

      systemPackages = with pkgs; [
        alacritty
        bazecor
        (discord.override
          {
            unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
              nativeBuildInputs = old.nativeBuildInputs ++ [pkgs.jq];
              postInstall =
                (old.postInstall or "")
                + ''
                  for app in $out/opt/*/; do
                    jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
                      "$app/resources/build_info.json" > build_info.json
                    install -m444 build_info.json "$app/resources/build_info.json"
                  done
                '';
            });
          })
        foot
        gimp
        inkscape
        libreoffice-stable
        obsidian
        pulseaudio
        signal-desktop
        spotify
        zed-editor

        inputs.zen-browser.packages.${stdenv.hostPlatform.system}.default
      ];
    };
  };
}
