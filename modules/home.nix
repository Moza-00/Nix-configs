{
  self,
  inputs,
  pkgs,
  ...
}:
{




  flake.homeModules.home = { lib, pkgs, ... }: {

    home = {
      stateVersion = "25.11";

      packages = [
        #pkgs.renameutils
        pkgs.bat
        pkgs.bat-extras.batdiff
        pkgs.bat-extras.batgrep
        pkgs.bat-extras.batman
        pkgs.bat-extras.prettybat
        pkgs.ctpv
        pkgs.dua
        pkgs.dust
        pkgs.eva
        pkgs.eza
        pkgs.fd
        pkgs.file
        pkgs.fzf
        pkgs.gemini-cli
        pkgs.p7zip
        pkgs.ripgrep
        pkgs.rsync
        pkgs.unrar
        pkgs.unzip
        pkgs.yt-dlp
        pkgs.xdg-desktop-portal-termfilechooser
      ];
    };

    xdg.mimeApps.defaultApplications."inode/directory" = "yazi.desktop";

    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
    xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];

    xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
      [filechooser]
      cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
      default_dir=$HOME
      env=TERMCMD=${pkgs.kitty}/bin/kitty --class yazi -e
      open_mode=suggested
      save_mode=last
    '';

    xdg.desktopEntries.yazi = {
      name = "Yazi";
      exec = "kitty --class yazi -e yazi %U";
      terminal = false;
      categories = [ "Utility" "FileManager" ];
      mimeType = [ "inode/directory" ];
    };
  };
}
