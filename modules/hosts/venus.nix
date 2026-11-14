{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.venus = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.desktop
##      self.nixosModules.minecraft
      self.nixosModules.moaaz
      self.nixosModules.nixos
      self.nixosModules.venus

      inputs.home-manager.nixosModules.home-manager

      {
        home-manager.useGlobalPkgs = true;
        home-manager.users.moaaz = {
          # SET THIS ONCE AND NEVER TOUCH IT AGAIN
          home.stateVersion = "25.11";
        };
      }
    ];
    specialArgs = { inherit inputs; };
  };

  flake.nixosModules.venus = { config, pkgs, lib, ... }: {
    ## boot
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;


      # Enable "Silent Boot"
      consoleLogLevel = 0;
      initrd.verbose = false;
      kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
      ];
    };

    # wm
    virtualisation = {
      libvirtd.enable = true;
      libvirtd.qemu.vhostUserPackages = [ pkgs.virtiofsd ];
    };


    ## networking
    networking = {
      # hostname
      hostName = "venus";
      useDHCP = lib.mkDefault true;

      # firewall
      firewall = {
#         enable = false;
#         allowPing = true;

        allowedUDPPorts = [

        ];

        allowedTCPPorts = [

        ];

      };
      nftables.enable = true;
      # networkmanager
      networkmanager = {
        enable = true;
      };
    };

    # time
    time = {

      # timezone
      timeZone = "America/Toronto";
      hardwareClockInLocalTime = true;
    };

    # Select internationalisation properties.
    i18n = {
      defaultLocale = "en_US.UTF-8";
    };
    # console
    console = {
      enable = true;
      font = "${pkgs.terminus_font}/share/consolefonts/ter-i16n.psf.gz";
      packages = with pkgs; [ terminus_font ];
      keyMap = "us";
    };

    ## hardware
    hardware = {
      enableAllFirmware = true;

      graphics = {
        enable = true;
        enable32Bit = true;
      };

    };

    powerManagement = {
      enable = true;
    };


    documentation = {
      nixos = {
        enable = false;
      };
    };

    # setup system
    system = {
      stateVersion = "25.11";
    };

    boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
    boot.kernelModules = [ "kvm-intel" ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/77aed02e-3076-4f0f-82be-8dc45ebb1ad0";
        fsType = "ext4";
      };

    fileSystems."/home/moaaz/home" =
      { device = "/dev/disk/by-uuid/53dbd8f2-1a20-4cbc-96f7-6630e55efb15";
        fsType = "exfat";
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/8C02-C1AD";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/8d1169b5-b272-49d9-b895-29ce84f01dbf"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
