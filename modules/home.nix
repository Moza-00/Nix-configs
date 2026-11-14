# modules/pkgs/home.nix
{
  self,
  inputs,
  pkgs,
  ...
}:
{
  flake.homeModules.home = { lib, pkgs, ... }: {

    # ---- Home Manager basics ----

    home = {
      stateVersion = "25.11";

      # ---- Packages ----

      packages = [
        # Viewing and paging (bat, plus its extras)
        pkgs.bat
        pkgs.bat-extras.batdiff
        pkgs.bat-extras.batgrep
        pkgs.bat-extras.batman
        pkgs.bat-extras.prettybat
        #pkgs.renameutils

        # Searching and finding
        pkgs.fd
        pkgs.fzf
        pkgs.ripgrep

        # Listing, disk usage, and file utilities
        pkgs.dua
        pkgs.dust
        pkgs.eza
        pkgs.file
        pkgs.rsync

        # Archives
        pkgs.p7zip
        pkgs.unrar
        pkgs.unzip

        # File previews and media
        pkgs.ctpv
        pkgs.eva
        pkgs.yt-dlp

        # System monitoring
        pkgs.dgop

        # Tools
        pkgs.gemini-cli

        # Portal file chooser backend
        pkgs.xdg-desktop-portal-termfilechooser
      ];
    };

    # ---- Default applications ----

    # Open directories with yazi
    xdg.mimeApps.defaultApplications."inode/directory" = "yazi.desktop";

    # ---- Desktop portal (file chooser) ----

    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
    xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];

    # termfilechooser config: use yazi in kitty as the file picker
    xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
      [filechooser]
      cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
      default_dir=$HOME
      env=TERMCMD=${pkgs.kitty}/bin/kitty --class yazi -e
      open_mode=suggested
      save_mode=last
    '';

    # ---- Desktop entries ----

    # Yazi launcher entry, used for opening directories
    xdg.desktopEntries.yazi = {
      name = "Yazi";
      exec = "kitty --class yazi -e yazi %U";
      terminal = false;
      categories = [ "Utility" "FileManager" ];
      mimeType = [ "inode/directory" ];
    };
  };
}

