# Modules

Every file below `modules/` is loaded by
[import-tree](https://github.com/vic/import-tree) and registers one or more
`flake.nixosModules.*` entries. Hosts import them by name, e.g.
`self.nixosModules.bootEfi`. `modules/system.nix` sets the flake-parts basics
(`systems` and `flakeModules.modules`).

## Base

`base` (`modules/features/base.nix`) is imported by every host. It pulls in
disko, nix-index-database, NUR and sops-nix, enables nixos-facter, and sets the
Zen kernel, CLI tools, fonts, firmware, Bluetooth, the `performance` CPU
governor and the Nix settings (flakes, Cachix substituters, daily GC, nix-ld).
It imports the following modules:

| Module           | File                            | Purpose                                  |
| ---------------- | ------------------------------- | ---------------------------------------- |
| `neovim`         | `features/neovim.nix`           | Wrapped Neovim as `$EDITOR`              |
| `keymapUsIntl`   | `features/keymap.nix`           | US international keymap                  |
| `localeDe`       | `features/locale.nix`           | German locale                            |
| `tmux`           | `features/tmux.nix`             | tmux                                     |
| `networkManager` | `features/network.nix`          | NetworkManager                           |
| `fish`           | `features/fish.nix`             | fish shell                               |
| `userFarbzen`    | `users/farbzen.nix`             | Main user with packages and sops age key |
| `userRoot`       | `users/root.nix`                | root with fish                           |
| `openVPN`        | `features/vpn/openvpn/base.nix` | OpenVPN with systemd password prompt     |

## Optional modules

| Module                      | File                                   | Purpose                                |
| --------------------------- | -------------------------------------- | -------------------------------------- |
| `bootEfi`                   | `features/boot.nix`                    | systemd-boot, quiet boot with Plymouth |
| `desktopHyprlandDux`        | `features/desktop/hyprland.nix`        | Hyprland, dux shell and greeter        |
| `desktopGnome`              | `features/desktop/gnome.nix`           | GNOME with GDM                         |
| `desktopCommon`             | `features/desktop/common.nix`          | PipeWire, Blueman, power daemons, apps |
| `steam`                     | `features/steam.nix`                   | Steam with open firewall ports         |
| `graphicsNvidia`            | `features/graphics/nvidia.nix`         | Proprietary NVIDIA driver              |
| `graphicsIntelPreBroadwell` | `features/graphics/intel.nix`          | VA-API for older Intel GPUs            |
| `openVPNNurgle`             | `features/vpn/openvpn/nurgle.nix`      | OpenVPN profile from sops secrets      |
| `openVPNTzeentch`           | `features/vpn/openvpn/tzeentch.nix`    | OpenVPN profile from sops secrets      |
| `wireguardTerra`            | `features/vpn/wireguard/wireguard.nix` | WireGuard `wg-terra`, no autostart     |

All paths are relative to `modules/`.

## Adding a host

1. Create `modules/hosts/<host>/configuration.nix` defining
   `flake.nixosConfigurations.<host>` with `base` and the wanted modules.
2. Add `_disko-config.nix` for the disk layout.
3. Generate the hardware report on the target machine and commit it:

   ```sh
   sudo nixos-facter -o modules/hosts/<host>/facter.json
   ```

> [!NOTE]
> Files prefixed with `_` are ignored by import-tree and must be imported
> explicitly by the host.
