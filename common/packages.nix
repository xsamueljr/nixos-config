{
  pkgs,
  pkgs-v3,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      # Desktop apps

      gnome-tweaks
      obsidian

      telegram-desktop

      # Development
      jdk21
      jetbrains.idea
      docker-compose
      gnome-boxes
      gh

      btop

      # gaming
      lutris
      heroic
      steam-run

      # warp
      cloudflare-warp

      # Nix-specific utilities
      nh
      nix-output-monitor
      nvd
    ])
    ++ (with pkgs.gnomeExtensions; [
      appindicator
      runcat
      blur-my-shell
    ])
    ++ (with pkgs-v3; [
      bun
      go
      opencode

      # gaming
      protonplus
    ])
    ++ (with pkgs-v3; [
      # CLI utils / apps
      wget
      curl
      aria2
      bat
      tree
      git
      micro
      openssh
      fastfetch
      zed-editor
      nil
      nixd
      ripgrep
      fd
      fzf

      # Desktop apps
      vlc
      obs-studio
      vscode-fhs
      brave
      vesktop

      # To be able to live in peace
      appimage-run
      distrobox
      gearlever

      azahar

      # Required by some AppImages (e.g., switchblade)
      libpng
    ]);
}
