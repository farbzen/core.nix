{inputs, ...}: {
  imports = with inputs; [
    flake-parts.flakeModules.modules
    wrappers.flakeModules.wrappers
  ];
  systems = ["x86_64-linux"];
}
