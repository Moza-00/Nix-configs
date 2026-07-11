{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.moaaz = { config, pkgs, ... }: {
#     # Enable sql(mariadb)
#     services = {
#       mysql = {
#         enable = true;
#         package = pkgs.mariadb;
#       };
#
#
#       # Localhost
#       httpd = {
#         enable = true;
#         enablePHP = true;
#         virtualHosts."localhost" = {
#           documentRoot = "/home/moaaz/Code";
#         };
#       };
#     };


    programs.zsh.enable = true;

    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users = {
        moaaz = {
          imports = [
            self.homeModules.home
            self.homeModules.moaaz
#             self.homeModules.ssh
          ];
        };
      };
    };





    users = {
      users.moaaz = {
        isNormalUser = true;
        description = "Moaaz";
        extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
        shell = pkgs.zsh;

        # Packages
        packages = with pkgs; [
          neovim
          git
          brave
        ];

        openssh.authorizedKeys.keys = [
          "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBP3tXTHU/cpty8I3avaU/WsND4/3FGxeRbjNvqlMlwLSMU9nPLWeNoWAowU2y7xNBXvDd0eWmeEOOG0KBtmOlSo="
          "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDEsspc9jtsL2rrPUiKnuOZ9WEd5OA9M5JXfICnyJnLbJFo/uoT4pLvT+SryMm96XE3FD8LznRS9XGRR2Zn5sOdr8tEwq9vM+qSrt5pY5xLjlQYRc2KBR8H040lf86ztvIxFqozCHbv0yTtnnnjiOZ1DZNA1Rr+t9a6LoGsdNdrZ4eYAyBSwBA6zqV4BcysFCT1O9tbpwTNY4St1/6MenGRp/QVZ8mrsfAW3RiPC65YXfX+Ydb96OZ/H0h7vdBTJwA1kXHTGNt9Lfiwu5TFDOK2LgkjmZXsGlWz7I7kHGP6pXssn4Er+b+MTiPqvNyfJcXYNIIoo1vgEn8Jz8o7nrTnWQdx8veB0mg3ag88eysrOXo1bau5vPWViE/Rj5NjQepn1IH1Kx0HIsNYn9ngqRG9gn0Jx4RQe7NxL5oqIaS3iodfFLnLHPyI5AQSISP8R4omEZjFZQ0K8T8o1u++FOY9mJeNRiNHykm0SjAk22cDtg5WrEzcBeK9x7CBmU2koRwL5wJ+yDgEHDmBBu/1cX5F7CzvfxR2GMph2BRpnNeE991Tz8YL4Xk0xUJ7WQaOO0WqSoMa/QJx6EiRcK17i25TUZbnNH/ALxQB211KgO4dnwyLXhcKl+G48KwD1kwKdAxF427m6LDBtHJFvRG0cBlA9VxfFap5QJTplfODthBaWw== anas"
        ];
      };

      groups = {
        moaaz = {
          gid = 1000;
        };
      };
    };
  };

  flake.homeModules.moaaz = { config, pkgs, ... }: {
      programs.zsh = {
        enable = true;
        shellAliases = {
          mount = "sudo mount";
          umount = "sudo umount";

          cp = "cp -iv";
          mv = "mv -iv";
          rm = "rm -vI";
          rsync = "rsync -vrPlu";
          mkd = "mkdir -pv";
          man = "batman";
          cat = "bat";
          rebuild_s = "sudo nixos-rebuild switch --flake //home/moaaz/Documents/nix-configs";
        };
      };


    home = {
      username = "moaaz";
      homeDirectory = "/home/moaaz";
      preferXdgDirectories = true;



      sessionVariables = {
        TERMINAL = "kitty";
        BROWSER = "brave";
        EDITOR = "nvim";
      };

    };
  };
}
