{ pkgs, ... }:

{
  virtualisation.docker = {
    enable = true;

    rootless = {
      enable = true;
      setSocketVariable = true;
    };

    package = pkgs.docker_29;
  };

  virtualisation.libvirtd.enable = true;
}
