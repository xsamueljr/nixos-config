{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../common
    ../../common/nvidia-base.nix
  ];

  networking.hostName = "nixos-desktop";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable Nixpkgs CUDA support (required for ollama-cuda)
  nixpkgs.config = {
    allowUnfree = true;
    cudaCapabilities = [ "8.9" ];  # RTX 4060 has compute capability 8.9
  };

  environment.systemPackages = with pkgs; [
    gamemode
  ];

  services.displayManager.autoLogin = {
    enable = true;
    user = "samuel";
  };

  services.ollama = {
    enable = true;
    acceleration = "cuda";  # Enable CUDA acceleration
    package = pkgs.ollama-cuda;  # Explicitly use CUDA package
    
    # Model storage directory (avoids duplicate models in ~/.ollama)
    models = "/var/lib/ollama/models";
    
    # Environment variables for CUDA
    environmentVariables = {
      CUDA_MODULE_LOADING = "LAZY";
      OLLAMA_KEEP_ALIVE = "5m0s";
    };
    
    # Load specified models
    loadModels = ["deepseek-r1:7b"];
    
    # Open firewall port 11434
    openFirewall = true;
  };
}
