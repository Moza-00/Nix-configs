{
  ...
}:
{
  flake.nixosModules.kde = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kdePackages.kate
      kdePackages.sddm-kcm
      kdePackages.plasma-pa
      wayland-utils
      wl-clipboard
    ];

    services = {
      displayManager = {
        sddm = {
	  enable = true;
	  wayland.enable = true;
	};
      };

      desktopManager = {
        plasma6 = {
          enable = true;
        };
      };
    };
  };
}
