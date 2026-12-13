# modules/pkgs/niri.nix
{
  self,
  inputs,
  ...
}:
{
  # Niri wayland compositor configuration, exposed as a flake wrapper
  flake.wrappers.niri = { pkgs, lib, ... }: {
    imports = [ inputs.wrappers.lib.wrapperModules.niri ];

    settings = {
      # ---- General ----

      # Where screenshots are saved (strftime-style timestamp in filename)
      screenshot-path = "~/pics/screenshots/Screenshot_%Y%m%d-%H%M%S.png";
      # Ask apps not to draw their own client-side decorations
      prefer-no-csd = true;

      # Slow all animations down to 70% of normal speed
      animations = {
        slowdown = 0.7;
      };

      # Hide the cursor after 3 seconds of inactivity or while typing
      cursor = {
        hide-after-inactive-ms = 3000;
        hide-when-typing = true;
      };

      # Debug options (accept xdg-activation tokens with an invalid serial)
      debug = {
        honor-xdg-activation-with-invalid-serial = [];
      };

      # Environment variables set for processes launched by niri
      environment = {
        DISPLAY = ":0";
      };

      # Don't show the hotkey overlay on startup
      hotkey-overlay = {
        skip-at-startup = true;
      };

      # ---- Input ----

      input = {
        # Focus follows the mouse pointer
        focus-follows-mouse = _: {};

        # Keyboard: numlock on, 300 ms delay before repeat, 50 repeats/sec, US layout
        keyboard = {
          numlock = true;
          repeat-delay = 300;
          repeat-rate = 50;

          xkb = {
            layout = "us";
          };
        };

        # Mouse: flat acceleration profile, slightly reduced speed
        mouse = {
          accel-profile = "flat";
          accel-speed = -0.3;
        };
      };

      # ---- Outputs (monitors) ----

      outputs = {
        # HDMI-A-1: 1920x1080 at 60 Hz, 1.3x scale, variable refresh rate enabled
        HDMI-A-1 = {
          mode = "1920x1080@60.00";
          scale = 1.3;
          variable-refresh-rate = _: {};
        };
      };

      # ---- Startup ----

      # Commands run when niri starts
      spawn-at-startup = [
        # Push session environment variables to systemd/dbus activation environment
        [ "dbus-update-activation-environment" "--systemd" "WAYLAND_DISPLAY" "XDG_CURRENT_DESKTOP" "DISPLAY" ]

        # Restart the DMS shell inside a kitty terminal
         [ "kitty" "-e" "dms" "restart" ]

      ];

      # ---- Keybindings ----

      binds = {

        # Locking, power menu, and monitor power-off
        "Mod+Backspace".spawn = [ "dms" "ipc" "lock" "lock" ];
        "Mod+Shift+Backspace".spawn = [ "dms" "ipc" "powermenu" "toggle" ];
        "Mod+Ctrl+Backspace" = _: {
          content = {
            power-off-monitors = {};
          };
        };

        # Volume Controls
        "Pause" = _: {

            content = {

            spawn = [ "pulsemixer" "--change-volume" "+5" ];

            };

            props = {
                allow-when-locked = true;
              };
            };

            "Scroll_Lock" = _: {

                content = {

                spawn = [ "pulsemixer" "--change-volume" "-5" ];

                };

                props = {
                  allow-when-locked = true;
                };
              };

              # Check ears


              "Mod+Alt+Pause".spawn = [ "check-ear" "right" ];
              "Mod+Alt+Scroll_Lock".spawn = [ "check-ear" "right" ];




	

        # Launchers and applications
        "Mod+D".spawn = [ "${self.packages.${pkgs.stdenv.hostPlatform.system}.bemenu}/bin/bemenu-run" ];
        "Mod+Shift+D".spawn = [ "dms" "ipc" "call" "spotlight" "toggle" ];
        "Mod+R".spawn-sh = [ "kitty -e yazi" ];
        "Mod+Return".spawn = [ "kitty" ];
        "Mod+W".spawn = [ "brave" ];
        "Mod+N".spawn = [ "com.logseq.Logseq" ];
        "Mod+B".spawn = [ "battery.sh" ];

        # Bookmark helper scripts
        "Mod+C".spawn = [ "bookmarks.sh" "--save" ];
        "Mod+Shift+C".spawn = [ "bookmarks.sh" "--copy" ];
        "Mod+V".spawn = [ "bookmarks.sh" "--type" ];

        # Column and window sizing / layout
        "Mod+Shift+B" = _: {
          content = {
            center-column = {};
          };
        };

        "Mod+Ctrl+C" = _: {
          content = {
            center-visible-columns = {};
          };
        };

        "Mod+F" = _: {
          content = {
            maximize-column = {};
          };
        };

        "Mod+Shift+F" = _: {
          content = {
            fullscreen-window = {};
          };
        };

        "Mod+Ctrl+F" = _: {
          content = {
            expand-column-to-available-width = {};
          };
        };

        "Mod+Y" = _: {
          content = {
            switch-preset-column-width = {};
          };
        };

        "Mod+Shift+Y" = _: {
          content = {
            toggle-column-tabbed-display = {};
          };
        };

        "Mod+H".set-column-width = "-10%";
        "Mod+L".set-column-width = "+10%";
        "Mod+Shift+H".set-window-height = "+10%";
        "Mod+Shift+L".set-window-height = "-10%";

        "Mod+Shift+Space" = _: {
          content = {
            toggle-window-floating = {};
          };
        };

        # Window and session actions
        "Mod+Q" = _: {
          content = {
            close-window = {};
          };

          props = {
            repeat = false;
          };
        };

        "Mod+Shift+Return" = _: {
          content = {
            toggle-overview = {};
          };

          props = {
            repeat = false;
          };
        };

        "Mod+Escape" = _: {
          content = {
            toggle-keyboard-shortcuts-inhibit = {};
          };

          props = {
            allow-inhibiting = false;
          };
        };

        "Mod+Shift+Slash" = _: {
          content = {
            show-hotkey-overlay = {};
          };
        };

        # Screenshots
        "Print".screenshot = [];
        "Mod+XF86AudioRaiseVolume".screenshot = [];
        "Ctrl+Print".screenshot-screen = [];
        "Shift+Print".screenshot-window = [];

        # Focus and move between monitors
        "Mod+Left" = _: {
          content = {
            focus-monitor-left = {};
          };
        };

        "Mod+Down" = _: {
          content = {
            focus-monitor-down = {};
          };
        };

        "Mod+Up" = _: {
          content = {
            focus-monitor-up = {};
          };
        };

        "Mod+Right" = _: {
          content = {
            focus-monitor-right = {};
          };
        };

        "Mod+Shift+Left" = _: {
          content = {
            move-column-to-monitor-left = {};
          };
        };

        "Mod+Shift+Down" = _: {
          content = {
            move-column-to-monitor-down = {};
          };
        };

        "Mod+Shift+Up" = _: {
          content = {
            move-column-to-monitor-up = {};
          };
        };

        "Mod+Shift+Right" = _: {
          content = {
            move-column-to-monitor-right = {};
          };
        };

        # Workspaces: switch to workspace 1-9, or move the focused column there
        "Mod+1".focus-workspace = 1;
        "Mod+2".focus-workspace = 2;
        "Mod+3".focus-workspace = 3;
        "Mod+4".focus-workspace = 4;
        "Mod+5".focus-workspace = 5;
        "Mod+6".focus-workspace = 6;
        "Mod+7".focus-workspace = 7;
        "Mod+8".focus-workspace = 8;
        "Mod+9".focus-workspace = 9;
        "Mod+Shift+1".move-column-to-workspace = 1;
        "Mod+Shift+2".move-column-to-workspace = 2;
        "Mod+Shift+3".move-column-to-workspace = 3;
        "Mod+Shift+4".move-column-to-workspace = 4;
        "Mod+Shift+5".move-column-to-workspace = 5;
        "Mod+Shift+6".move-column-to-workspace = 6;
        "Mod+Shift+7".move-column-to-workspace = 7;
        "Mod+Shift+8".move-column-to-workspace = 8;
        "Mod+Shift+9".move-column-to-workspace = 9;

        # Column and window navigation (J = left/down, K = right/up)
        "Mod+J" = _: {
          content = {
            focus-column-left-or-last = {};
          };
        };

        "Mod+K" = _: {
          content = {
            focus-column-right-or-first = {};
          };
        };

        "Mod+Shift+J" = _: {
          content = {
            move-column-left-or-to-monitor-left = {};
          };
        };

        "Mod+Shift+K" = _: {
          content = {
            move-column-right-or-to-monitor-right = {};
          };
        };

        "Mod+Alt+J" = _: {
          content = {
            consume-or-expel-window-left = {};
          };
        };

        "Mod+Alt+K" = _: {
          content = {
            consume-or-expel-window-right = {};
          };
        };

        "Mod+Ctrl+J" = _: {
          content = {
            focus-window-or-workspace-down = {};
          };
        };

        "Mod+Ctrl+K" = _: {
          content = {
            focus-window-or-workspace-up = {};
          };
        };

        "Mod+Ctrl+Shift+J" = _: {
          content = {
            move-window-down-or-to-workspace-down = {};
          };
        };

        "Mod+Ctrl+Shift+K" = _: {
          content = {
            move-window-up-or-to-workspace-up = {};
          };
        };

        # Hardware keys: backlight, keyboard backlight, and volume.
        # allow-when-locked lets these work on the lock screen.
        "XF86MonBrightnessUp" = _: {
          content = {
            spawn = [ "brightnessctl" "--class=backlight" "set" "+10%" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86MonBrightnessDown" = _: {
          content = {
            spawn = [ "brightnessctl" "--class=backlight" "set" "10%-" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86KbdBrightnessUp" = _: {
          content = {
            spawn = [ "brightnessctl" "--device=smc::kbd_backlight" "set" "+10%" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86KbdBrightnessDown" = _: {
          content = {
            spawn = [ "brightnessctl" "--device=smc::kbd_backlight" "set" "10%-" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86AudioRaiseVolume" = _: {
          content = {
            spawn = [ "pulsemixer" "--change-volume" "+5" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86AudioLowerVolume" = _: {
          content = {
            spawn = [ "pulsemixer" "--change-volume" "-5" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
        "XF86AudioMute" = _: {
          content = {
            spawn = [ "pulsemixer" "--toggle-mute" ];
          };

          props = {
            allow-when-locked = true;
          };
        };
      };

      # ---- Window rules ----

      # Round the window corners (radius 20) and clip content to that shape
      window-rules = [
        {
          geometry-corner-radius = 20.0;
          clip-to-geometry = true;
        }
      ];

      # ---- Layout ----

      layout = {
        # No gaps between windows
        gaps = 0;

        # 3 px window border; active uses base08 and inactive uses base00 from the theme
        border = {
          width = 3;

          active-color = self.theme.base08;
          inactive-color = self.theme.base00;
        };

        # New columns take half the screen width
        default-column-width = {
          proportion = 0.5;
        };

        # 1 px focus ring
        focus-ring = {
          width = 1;
        };

        # No struts (no reserved space for panels or bars on any edge)
        struts = {
          bottom = 0;
          left = 0;
          right = 0;
          top = 0;
        };
      };
    };
  };
}
