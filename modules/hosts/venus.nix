{
  self,
  inputs,
  ...
}:
{
  # ---------------------------------------------------------------------------
  # Host definition
  # ---------------------------------------------------------------------------
  flake.nixosConfigurations.venus = inputs.nixpkgs.lib.nixosSystem {

    modules = [

      self.nixosModules.desktop
      self.nixosModules.minecraft
      self.nixosModules.scripts
      self.nixosModules.moaaz
      self.nixosModules.nixos
      self.nixosModules.venus

      inputs.home-manager.nixosModules.home-manager

      # Home Manager settings for the moaaz user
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

  # ---------------------------------------------------------------------------
  # Venus machine module
  # ---------------------------------------------------------------------------
  flake.nixosModules.venus = { config, pkgs, lib, ... }: {

    # -------------------------------------------------------------------------
    # Boot
    # -------------------------------------------------------------------------
    boot = {
      # Latest kernel. Can break out-of-tree modules such as ZFS or some NVIDIA drivers.
      kernelPackages = pkgs.linuxPackages_latest;

      # Silent boot
      consoleLogLevel = 0;
      initrd.verbose = false;

      # "splash" removed: it only works with Plymouth enabled
      kernelParams = [
        "quiet"
        "boot.shell_on_fail"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
      ];
    };

    # Kernel modules needed at boot and for virtualization on Intel
    boot.initrd.availableKernelModules = [
      "xhci_pci"
      "ehci_pci"
      "ahci"
      "usbhid"
      "usb_storage"
      "sd_mod"
    ];

    boot.kernelModules = [ "kvm-intel" ];

    # -------------------------------------------------------------------------
    # Virtualization
    # -------------------------------------------------------------------------
    virtualisation = {
      libvirtd.enable = true;
      libvirtd.qemu.vhostUserPackages = [ pkgs.virtiofsd ];
    };

    # -------------------------------------------------------------------------
    # Networking
    # -------------------------------------------------------------------------
    networking = {
      hostName = "venus";

      firewall = {
        # enable = false;     # disables the firewall entirely
        # allowPing = true;

        allowedUDPPorts = [ ];
        allowedTCPPorts = [ ];
      };

      nftables.enable = true;

      # NetworkManager handles DHCP, so useDHCP is no longer set here
      networkmanager.enable = true;
    };

    # -------------------------------------------------------------------------
    # Time and locale
    # -------------------------------------------------------------------------
    time = {
      timeZone = "America/Toronto";

      # Off: keeps the hardware clock in UTC, which Linux expects.
      # Set to true only if you dual-boot with Windows.
      hardwareClockInLocalTime = false;
    };

    i18n.defaultLocale = "en_US.UTF-8";

    # -------------------------------------------------------------------------
    # Console
    # -------------------------------------------------------------------------
    console = {
      enable = true;
      font = "${pkgs.terminus_font}/share/consolefonts/ter-i16n.psf.gz";
      keyMap = "us";
    };

    # -------------------------------------------------------------------------
    # Hardware
    # -------------------------------------------------------------------------
    hardware = {
      # Enables all firmware, including non-free blobs
      enableAllFirmware = true;

      graphics = {
        enable = true;
        enable32Bit = true;

        extraPackages = with pkgs; [
          intel-media-driver # VA-API / QuickSync video acceleration
        ];
      };
    };

    
    services.xserver.videoDrivers = [ "intel" ]; 

    # CPU microcode updates
    hardware.cpu.intel.updateMicrocode =
      lib.mkDefault config.hardware.enableRedistributableFirmware;

    # -------------------------------------------------------------------------
    # Power
    # -------------------------------------------------------------------------
    powerManagement.enable = true;

    # -------------------------------------------------------------------------
    # Documentation
    # -------------------------------------------------------------------------
    documentation.nixos.enable = false;

    # -------------------------------------------------------------------------
    # System
    # -------------------------------------------------------------------------
    system.stateVersion = "25.11";

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    # -------------------------------------------------------------------------
    # Filesystems
    # -------------------------------------------------------------------------
    fileSystems."/" = {
      device = "/dev/disk/by-uuid/77aed02e-3076-4f0f-82be-8dc45ebb1ad0";
      fsType = "ext4";
    };

    # nofail: boot continues if this disk is missing or fails
    fileSystems."/home/moaaz/home" = {
      device = "/dev/disk/by-uuid/53dbd8f2-1a20-4cbc-96f7-6630e55efb15";
      fsType = "ext4";
      options = [ "nofail" ];
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/8C02-C1AD";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

    # -------------------------------------------------------------------------
    # Swap
    # -------------------------------------------------------------------------
    swapDevices = [
      { device = "/dev/disk/by-uuid/8d1169b5-b272-49d9-b895-29ce84f01dbf"; }
    ];
  };
}

