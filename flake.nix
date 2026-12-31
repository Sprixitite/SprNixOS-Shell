{

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, quickshell }@inputs : 
  let lib = nixpkgs.lib;
      eachSupportedSystem = lib.genAttrs lib.systems.flakeExposed;
  in {
    shell = eachSupportedSystem (
      system:
    let pkgs = nixpkgs.legacyPackages.${system};
    in {
        autostart  = [
          "${lib.getExe quickshell.packages.${system}.default} -c SprNixOS_Shell"
          pkgs.hyprpaper
        ];
        deps       = [
          quickshell.packages.${system}.default
          pkgs.hyprpaper
          pkgs.hyprlauncher
          pkgs.flameshot
        ];
        dotfiles   = {
          ".config/quickshell/SprNixOS_Shell" = ./SprNixOS_Shell;
          ".config/hypr/shells/SprNixOS"      = ./SprNixOS_Hypr;
          ".config/hypr/hyprpaper.conf"       = ./hyprpaper.conf;
        };
      };
    );
  };

}