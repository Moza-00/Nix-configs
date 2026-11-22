{
  self,
  inputs,
  pkgs,
  ...
}:
{
  flake.homeModules.home = { lib, pkgs, ... }: {

    # ============================================================================
    # Home Basics
    # ============================================================================

    home = {
      stateVersion = "25.11";
      username = "moaaz";
      homeDirectory = "/home/moaaz";

      # ==========================================================================
      # Packages
      # ==========================================================================

      packages = [
        # Archives & compression
        pkgs.p7zip
        pkgs.unrar
        pkgs.unzip

        # File management & browsing
        pkgs.ctpv                    # File previews
        pkgs.dua                     # Disk usage (interactive)
        pkgs.dust                    # Disk usage (tree view)
        pkgs.eza                     # Modern ls replacement
        pkgs.fd                      # Modern find replacement
        pkgs.file                    # Identify file types
        pkgs.fzf                     # Fuzzy finder
        pkgs.rsync                   # File synchronization
        pkgs.xdg-desktop-portal-termfilechooser # File chooser portal backend

        # Text & output
        pkgs.bat                     # cat with syntax highlighting
        pkgs.bat-extras.batdiff      # diff using bat
        pkgs.bat-extras.batgrep      # grep using bat
        pkgs.bat-extras.batman       # man pages using bat
        pkgs.bat-extras.prettybat    # Format and highlight code with bat
        # pkgs.renameutils

        # Data & searching
        pkgs.jq                      # JSON processor
        pkgs.ripgrep                 # Fast recursive search

        # System & utilities
        pkgs.eva                     # Calculator
        pkgs.psmisc                  # Process tools (killall, pstree, etc.)
        pkgs.wayland-utils           # Wayland diagnostics (wayland-info)
        pkgs.yt-dlp                  # Video and audio downloader
        inputs.dgop.packages.${pkgs.system}.default # System monitoring (flake input)
      ];
    };

    # ============================================================================
    # File Manager Defaults
    # ============================================================================

    xdg = {
      mimeApps.defaultApplications."inode/directory" = "yazi.desktop";

      # Desktop portal for file choosers
      portal = {
        extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
        config.common."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
      };

      # termfilechooser config: use yazi in kitty as the file picker
      configFile."xdg-desktop-portal-termfilechooser/config".text = ''
        [filechooser]
        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
        default_dir=$HOME
        env=TERMCMD=${pkgs.kitty}/bin/kitty --class yazi -e
        open_mode=suggested
        save_mode=last
      '';

      # Yazi launcher entry, used for opening directories
      desktopEntries.yazi = {
        name = "Yazi";
        exec = "kitty --class yazi -e yazi %U";
        terminal = false;
        categories = [ "Utility" "FileManager" ];
        mimeType = [ "inode/directory" ];
      };
    };
  };
}

