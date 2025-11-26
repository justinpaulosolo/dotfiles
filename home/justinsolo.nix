{ config, pkgs, inputs, ... }:

{
  home.username = "justinsolo";
  home.homeDirectory = "/home/justinsolo";
  home.stateVersion = "25.05";

  # User packages
  home.packages = with pkgs; [
    # Add your packages here
    # htop
    # ripgrep
    # fd
  ];

  # Git
  programs.git = {
    enable = true;
    userName = "justinsolo";
    userEmail = "your-email@example.com";  # TODO: Change this
  };

  # Bash
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";
      ".." = "cd ..";
      "..." = "cd ../..";
      
      # NixOS shortcuts
      nrs = "sudo nixos-rebuild switch --flake ~/dotfiles";
      nrb = "sudo nixos-rebuild boot --flake ~/dotfiles";
      nrt = "sudo nixos-rebuild test --flake ~/dotfiles";
      nfu = "cd ~/dotfiles && nix flake update && cd -";
      
      # Git shortcuts
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
    };
    
    bashrcExtra = ''
      export EDITOR=nvim
      PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
    '';
  };

  # i3
  xsession.windowManager.i3 = {
    enable = true;
    config = {
      modifier = "Mod4";
      terminal = "kitty";
      
      keybindings = let
        mod = config.xsession.windowManager.i3.config.modifier;
      in {
        "${mod}+Return" = "exec kitty";
        "${mod}+d" = "exec dmenu_run";
        "${mod}+Shift+q" = "kill";
        
        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";
        
        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";
        
        "${mod}+b" = "split h";
        "${mod}+v" = "split v";
        "${mod}+f" = "fullscreen toggle";
        
        "${mod}+s" = "layout stacking";
        "${mod}+w" = "layout tabbed";
        "${mod}+e" = "layout toggle split";
        
        "${mod}+Shift+space" = "floating toggle";
        "${mod}+space" = "focus mode_toggle";
        
        "${mod}+1" = "workspace number 1";
        "${mod}+2" = "workspace number 2";
        "${mod}+3" = "workspace number 3";
        "${mod}+4" = "workspace number 4";
        "${mod}+5" = "workspace number 5";
        "${mod}+6" = "workspace number 6";
        "${mod}+7" = "workspace number 7";
        "${mod}+8" = "workspace number 8";
        "${mod}+9" = "workspace number 9";
        
        "${mod}+Shift+1" = "move container to workspace number 1";
        "${mod}+Shift+2" = "move container to workspace number 2";
        "${mod}+Shift+3" = "move container to workspace number 3";
        "${mod}+Shift+4" = "move container to workspace number 4";
        "${mod}+Shift+5" = "move container to workspace number 5";
        "${mod}+Shift+6" = "move container to workspace number 6";
        "${mod}+Shift+7" = "move container to workspace number 7";
        "${mod}+Shift+8" = "move container to workspace number 8";
        "${mod}+Shift+9" = "move container to workspace number 9";
        
        "${mod}+Shift+c" = "reload";
        "${mod}+Shift+r" = "restart";
        "${mod}+Shift+e" = "exec i3-msg exit";
        "${mod}+Ctrl+l" = "exec i3lock -c 000000";
      };
      
      bars = [{
        position = "bottom";
        statusCommand = "${pkgs.i3status}/bin/i3status";
      }];
    };
  };

  # Kitty
  programs.kitty = {
    enable = true;
    settings = {
      font_size = 12;
      background_opacity = "0.95";
    };
  };

  # Neovim
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    extraConfig = ''
      set number
      set relativenumber
      set expandtab
      set tabstop=2
      set shiftwidth=2
      syntax on
    '';
  };

  programs.home-manager.enable = true;
}
