{ ... }:
{
  home.username = "samuel";
  home.homeDirectory = "/home/samuel";
  home.stateVersion = "25.11";

  # para android
  home.sessionVariables = {
    ANDROID_SDK_ROOT = "$HOME/Android/Sdk";
    ANDROID_HOME = "$HOME/Android/Sdk"; # algunos tools legacy usan esta
    NIXPKGS_ALLOW_UNFREE = 1;
    NIXOS_OZONE_WL = 1;
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos btw";
      nrs = "sudo -v && nh os switch ~/nixos-config";
      zed = "zeditor";
    };
    initExtra = ''
      function mkcd() {
        mkdir -p $1 && cd $1
      }
    '';
  };

  programs.git = {
    enable = true;

    settings = {
      user.name = "xsamueljr";
      user.email = "git@xsamueljr.anonaddy.me";
      init.defaultBranch = "main";
    };
  };

  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "JetBrains Mono";
      background-opacity = 0.8;
    };
  };

  programs.home-manager.enable = true;

  # Television integration for nix-search-tv
  programs.nix-search-tv.enableTelevisionIntegration = true;

  # Fzf integration - ns command for fuzzy searching nix packages
  programs.bash.shellAliases = {
    ns="nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
  };
}
