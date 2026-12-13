{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.scripts = { config, pkgs, ... }: {



        environment.systemPackages = with pkgs; [

        # Package that are used
        alsa-utils

        # The script
        # "check-ear" is the first input for the script and it detects if its left or right for the second input
        (writeShellScriptBin "check-ear" ''
            side="''${1:-right}"
            case "$side" in
            left) ch=1 ;;
            right) ch=2 ;;
            *) echo "usage: check-ear [left|right]" >&2; exit 1 ;;
            esac
            exec ${pkgs.coreutils}/bin/timeout 0.5 ${pkgs.alsa-utils}/bin/speaker-test \
            -t sine -f 350 -c 2 -s "$ch" -l 1 > /dev/null 2>&1
        '')

        ];

    };
}
