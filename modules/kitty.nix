{
  pkgs,
  config,
  lib,
  ...
}:
with builtins;
with lib;
{
  options.myhome.kitty = {
    enable = mkOption {
      description = "enable kitty";
      type = lib.types.bool;
      default = false;
    };
  };

  config = mkIf config.myhome.kitty.enable {
    # home.packages = with pkgs; [ kitty ];
    # xdg.configFile."kitty".source = ./.;
    programs.kitty.enable = true;
    # programs.kitty.font.package = pkgs.nerd-fonts.fira-code;
    stylix.targets.kitty.enable = true;
  };
}
