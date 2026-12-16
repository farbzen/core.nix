{
  flake.nixosModules.bootEfi.boot = {
    plymouth.enable = true;
    consoleLogLevel = 3;
    kernelParams = ["quiet" "splash" "boot.shell_on_fail" "udev.log_priority=3" "rd.systemd.show_status=auto"];
    loader = {
      timeout = 0;
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };
}
