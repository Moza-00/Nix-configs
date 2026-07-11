{
  inputs,
  ...
}:
{


  flake.wrappers.yazi = {
    imports = [ inputs.wrappers.lib.wrapperModules.yazi ];





    # configure yazi settings
    settings = {

      # yazi.toml (For Nixos)
      yazi = {

        # Manage how yazi sorts and looks
        mgr = {

          sort_by = "size";
          linemode = "size";
          ratio = [ 1 4 3 ];
          sort_sensitive = true;
          sort_reverse = true;
          sort_dir_first = true;
          show_symlink = true;

        };


        # Customize how the preview looks
        preview = {


          tab_size = 1;
          max_width = 600;
          max_height = 900;
          image_filter = "lanczos3";
          image_quality = 90;

        };

        # Set default apps to use when opening, etc
        opener = {

          edit = [
              { run = "nvim %s"; block = true; for = "unix"; }
          ];

          open = [
            { run = "xdg-open %s1"; desc = "Open"; }
          ];

        };

        # No open because default is good

      };

      # Setup keymap
      keymap = {

        mgr = {
          prepend_keymap = [
            {
              on   = "<C-c>";
              run  = ["cd ~/" "quit"];
              desc = "cd to home";
            }
            {
              on   = "<C-s>";
              run  = "hidden toggle";
              desc = "Toggle hidden with `Ctrl + s`";
            }
            {
              on   = ["g" "b"];
              run  = "shell -- echo $(pwd) > /tmp/yazi_bookmark";
              desc = "Set current directory as bookmark";
            }
            {
              on   = ["'"];
              run  = "shell -- ya emit cd \"$(cat /tmp/yazi_bookmark)\"";
              desc = "Change directory to bookmarked location";
            }
          ];
        };
      };
	
      theme = {


        app = {

        };


        filetype = {


        rules = [

          # Nix file
          {
            url = "*.nix";
            fg = "#3E5993";
          }
          # Image
          {
          mime = "image/*";
          fg = "green";
          }
          # Video
          {
          mime = "{audio,video}/*";
          fg = "lightblue";
          }
          # Empty file
          {
          mime = "inode/empty";
          fg = "#3b3b3b";
          }
          # Orphan symbolic links
          {
          url = "*"; is = "orphan";
          fg = "yellow";
          }
          # Archives
          {
          mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
          fg = "red";
          }
          # Fallback
          {
          url = "*/";
          fg = "blue";
          }
        ];

        };
      };
    };
  };
}
