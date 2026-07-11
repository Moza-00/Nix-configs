{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.nixos = { pkgs, ... }: {




    # Fonts
    fonts = {
      packages = [
        pkgs.nerd-fonts.jetbrains-mono
        pkgs.noto-fonts
        pkgs.noto-fonts-cjk-sans
        pkgs.noto-fonts-color-emoji
      ];
    };

    ## environment
    environment = {

      # variables
      sessionVariables = rec {
        XDG_CACHE_HOME = "$HOME/.local/var/cache";
        XDG_CONFIG_HOME = "$HOME/.local/etc";
        XDG_DATA_HOME = "$HOME/.local/share";
        XDG_STATE_HOME = "$HOME/.local/var/state";
        ZDOTDIR = "$XDG_CONFIG_HOME/zsh";
  
        XDG_BIN_HOME = "$HOME/.local/bin";
        PATH = [
          "${XDG_BIN_HOME}"
        ];
      };
  
      # system pkgs
      systemPackages = with pkgs; [
        bemenu
        brightnessctl
        xwayland-satellite
        cacert
        curl
        fail2ban
        home-manager
        linux-firmware
        pulsemixer
        php
        qimgv
        steam-run
        tree
        umu-launcher
        unityhub
        unrar
        unzip
        virt-manager
        self.packages.${pkgs.stdenv.hostPlatform.system}.kitty
        self.packages.${pkgs.stdenv.hostPlatform.system}.niri
        self.packages.${pkgs.stdenv.hostPlatform.system}.yazi
        self.packages.${pkgs.stdenv.hostPlatform.system}.bemenu
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };


    xdg = {
      portal = {
        enable = true;
        xdgOpenUsePortal = true;
      };

      mime.defaultApplications = {
        # Set qimgv as default for common image formats it supports
        "image/jpeg" = "qimgv.desktop";
        "image/png" = "qimgv.desktop";
        "image/gif" = "qimgv.desktop";
        "image/webp" = "qimgv.desktop";
        "image/svg+xml" = "qimgv.desktop";
        "image/tiff" = "qimgv.desktop";
        "image/bmp" = "qimgv.desktop";
        "image/x-portable-pixmap" = "qimgv.desktop";
        "image/x-portable-graymap" = "qimgv.desktop";
        "image/x-portable-bitmap" = "qimgv.desktop";
        "image/x-portable-anymap" = "qimgv.desktop";
        # Add other specific MIME types for AVIF, JPEG-XL, etc., if their plugins are installed

        # Set gwenview as the default for all other unspecified image types
        "image/*" = "org.kde.gwenview.desktop";
      };
    };

    nixpkgs = {
      config = {
        # allow unfree packages
        allowUnfree = true;
      };
    };

    # Enable steam
    programs.steam = {

    enable = true;
#       remotePlay.openFirewall = true;        # For Steam Remote Play
#       dedicatedServer.openFirewall = true;   # For hosting Source servers
#       localNetworkGameTransfers.openFirewall = true; # For local network game transfers

    };

    programs.gamemode.enable = true;         # Enable GameMode for performance
    programs.gamescope.enable = true;        # Enable Gamescope compositor

    # Command line
    programs = {
      zsh = {
        enable = true;
      };
    };
  
    nix = {
      enable = true;

      settings = {
        # nix-command and flake
        experimental-features = [ "nix-command" "flakes" ];
        # other stuff
        auto-optimise-store = true;
        substituters = [
          "https://cache.nixos.org"
        ];
      };
    };
  
    ## security
    security = {
      pam = {
        services = {
          su = {
            requireWheel = true;
          };
  
          system-login = {
            failDelay = {
              enable = true;
              delay = 4000000;
            };
          };
        };
      };
  
      # polkit
      polkit = {
        enable = true;
      };
  
      # rtkit
      rtkit = {
        enable = true;
      };
    };
  
    ## services
    services = {

      # dbus
      dbus = {
        enable = true;
        implementation = "broker";
      };
  
      flatpak = {
        enable = true;
      };


      # Enable the OpenSSH daemon.
      openssh = {
        enable = true;

        # require public key authentication for better security
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
          AllowUsers = [ "moaaz" ];
        };
      };
  
      # pipewire
      pipewire = {
        enable = true;
  
        alsa = {
          enable = true;
          support32Bit = true;
        };
  
        pulse = {
          enable = true;
        };
  
        wireplumber = {
          enable = true;
        };
      };
  
      udisks2 = {
        enable = true;
      };
    };




    # Nix-ld
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        libX11
        libGL
        libXrandr
        libXcursor
        libXi
        libXinerama
        pulseaudio            # PulseAudio support
        jack2                 # JACK audio server
        libjack2              # JACK client library
        libsndfile            # Library for reading/writing audio files
        libvorbis             # Vorbis audio codec
        libopus               # Opus audio codec
        libogg                # Ogg container format
      ];
    };
  };
}
