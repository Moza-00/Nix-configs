{
  inputs,
  ...
}:
{
  flake.nixosModules.minecraft = { pkgs, lib, ... }: {


    # import nix-minecraft
    imports = [ inputs.nix-minecraft.nixosModules.minecraft-servers ];
    nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];


    systemd = {

      services = {

        minecraft-server-home-server = {

            # Server start options

            startLimitIntervalSec = lib.mkForce 300; # within Seconds
            startLimitBurst = lib.mkForce 5; # Max Restarts

          serviceConfig = {

            # Server accessing options

            ProtectHome = lib.mkForce "false";

            # Server start options

            Restart = "always";
            RestartSec = 15;

#             # Identify what the server is
#
#             User = "minecraft";
#             WorkingDirectory = "/srv/minecraft/home-server";
#             ExecStart = "${pkgs.minecraft-server}/bin/minecraft-server -Xmx4096M";




          };
        };
      };
    };

    users = {

      users = {

        moaaz.homeMode = "711";


      };
    };


    services = {


      # Enable/Define server
      minecraft-servers = {
        enable = true;
        eula = true;


        servers = {

          home-server = {
            enable = true;
            openFirewall = true;

            package = pkgs.fabricServers.fabric-26_4.override {
              jre_headless = pkgs.openjdk25_headless;
            };

            jvmOpts = "-Xms2048M -Xmx4096M";

            serverProperties = {
              gamemode = "survival";
              difficulty = "normal";
              simulation-distance = 6;
              level-seed = "12362";
              server-port = 25565;
              motd = "Welcome to the server of __Moza__ (:";
              white-list = false;
              max-players = 5;
              online-mode = false;
            };

            symlinks = {



              "mods" = "/home/moaaz/Mods";





            /*
              mods = pkgs.linkFarmFromDrvs "mods" (
                builtins.attrValues {
                  geyser = pkgs.fetchurl { url = "https://cdn.modrinth.com/data/wKkoqHrH/versions/6uw7I3Qj/geyser-fabric-Geyser-Fabric-2.9.6-b1133.jar"; sha512 = "e777f6bd3511dcca2ac9308bc2360f44246ae9c5286506a2fd8d83915781e1337a8c158291a3e6d6f42f76b04a7f78a8e572793d53846eb986a0fd87dd60ec0c"; };
                  fabric-api = pkgs.fetchurl { url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/i5tSkVBH/fabric-api-0.141.3%2B1.21.11.jar"; sha512 = "c20c017e23d6d2774690d0dd774cec84c16bfac5461da2d9345a1cd95eee495b1954333c421e3d1c66186284d24a433f6b0cced8021f62e0bfa617d2384d0471"; };
                  Jei = pkgs.fetchurl { url = "https://cdn.modrinth.com/data/u6dRKJwZ/versions/oHe0elMI/jei-1.21.11-fabric-27.4.0.22.jar"; sha512 = "4de9d355a9a7325590b2064d84e93e217051dc44e2b38f063ad347998af3f0f3a4d1655a020b23d955d78cc66b5443d4f4d5f63a82ac2c0b206b23d9dc1d30ce"; };
                  Flood-gate = pkgs.fetchurl { url = "https://cdn.modrinth.com/data/bWrNNfkb/versions/wzwExuYr/Floodgate-Fabric-2.2.6-b54.jar"; sha512 = "aae816d98e2233167602c053becb43ffb6880451296fab2f3c6a6cd4c8bdc8208955d73e1089f9acdd8c1dccee7835c0b33fc42413ab317d9a9feee7b29de1af"; };


                }
              );*/




            };
          };
        };
      };
    };
  };
}


