{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.nixos = { pkgs, ... }: {

    # ============================================================================
    # Nix & Nixpkgs
    # ============================================================================

    nixpkgs = {
      config = {
        # Allow unfree packages
        allowUnfree = true;
      };
    };

    nix = {
      enable = true;

      settings = {
        # Enable the nix-command and flakes experimental features
        experimental-features = [ "nix-command" "flakes" ];

        # Deduplicate the store to save disk space
        auto-optimise-store = true;

        substituters = [
          "https://cache.nixos.org"
        ];
      };
    };

    # ============================================================================
    # Fonts
    # ============================================================================

    fonts = {
      packages = [
        pkgs.nerd-fonts.jetbrains-mono
        pkgs.noto-fonts
        pkgs.noto-fonts-cjk-sans
        pkgs.noto-fonts-color-emoji
      ];
    };

    # ============================================================================
    # Environment
    # ============================================================================

    environment = {

      # Session variables (XDG base directories and PATH)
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

      # System packages
      systemPackages = with pkgs; [
        # System utilities
        bemenu
        brightnessctl
        cacert
        curl
	dhcpcd
        fail2ban
        home-manager
        linux-firmware
        pulsemixer
        tree
        unzip

        # Development & tools
        php
	netcat
	nmap
	socat
        steam-run
	subfinder
	tcpdump
	vscodium
        

        # Media & applications
        qimgv
        xwayland-satellite

        # Gaming
	prismlauncher
        umu-launcher
        unityhub
        unrar

        # Virtualization
        #virt-manager

        # Custom packages from flake inputs
        self.packages.${pkgs.stdenv.hostPlatform.system}.kitty
        self.packages.${pkgs.stdenv.hostPlatform.system}.niri
        self.packages.${pkgs.stdenv.hostPlatform.system}.yazi
        self.packages.${pkgs.stdenv.hostPlatform.system}.bemenu
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };

    # ============================================================================
    # XDG & Default Applications
    # ============================================================================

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

    # ============================================================================
    # Programs
    # ============================================================================

    # Steam
    programs.steam = {
      enable = true;
      # remotePlay.openFirewall = true;             # For Steam Remote Play
      # dedicatedServer.openFirewall = true;        # For hosting Source servers
      # localNetworkGameTransfers.openFirewall = true; # For local network game transfers
    };

    # Gaming performance
    programs.gamemode.enable = true;   # GameMode for performance
    programs.gamescope.enable = true;  # Gamescope compositor

    # Shell
    programs = {
      zsh = {
        enable = true;
      };
    };

    # nix-ld (run unpatched dynamically linked binaries)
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

    # ============================================================================
    # Security
    # ============================================================================

    security = {
      pam = {
        services = {
          # Only members of the wheel group can use su
          su = {
            requireWheel = true;
          };

          # Delay after failed system logins (delay is in microseconds)
          system-login = {
            failDelay = {
              enable = true;
              delay = 4000000;
            };
          };
        };
      };

      # Polkit for privilege escalation prompts
      polkit = {
        enable = true;
      };

      # Realtime scheduling for audio
      rtkit = {
        enable = true;
      };
    };

    # ============================================================================
    # Services
    # ============================================================================

    services = {

      # D-Bus message bus
      dbus = {
        enable = true;
        implementation = "broker";
      };

      # Flatpak application support
      flatpak = {
        enable = true;
      };

      # OpenSSH daemon: key-based authentication only
      openssh = {
        enable = true;

        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
          AllowUsers = [ "moaaz" ];
        };
      };

      # PipeWire audio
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

      # Disk mounting and management
      udisks2 = {
        enable = true;
      };
    };
  };
}

