{ ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;

  services.cloudflare-warp.enable = true;

  # Syncthing
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "samuel";
    group = "users";
    dataDir = "/home/samuel";
    configDir = "/home/samuel/.config/syncthing";
  };
}
