{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {   
      user = {
        name = "dilokomi";
        email = "baka@dilokomi.moe";
      };
      init = {
        defaultBranch = "main";
      };
      core = {
        editor = "nvim";
      };
    };
  };
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "Host github.com" = {
        hostname = "ssh.github.com";
        user = "git";
        port = 443;
        identityFile = "~/.ssh/github";
        identitiesOnly = true;
      };
    };
  };
  programs.foot = {
    enable = true;
    # server.enable = true;
    settings = {
      main = {
	font = "Maple Mono NF CN:size=14";
	include="~/.config/foot/themes/noctalia";
      };
      colors-dark = {
	alpha = "0.8";
	blur = "yes";
      };
    };
  };
  xdg.configFile."niri/config.kdl" = {
    source =  ./niri/config.kdl;
    force = true;
  };

  #xdg.configFile."niri/config.kdl".source = ./config.kdl;
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";
}
