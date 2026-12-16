{
    description = "Nixos system configurations";

    inputs = {
        nixos-hardware.url    = "github:NixOS/nixos-hardware";
        nixos-raspberrypi.url = "github:nvmd/nixos-raspberrypi/main";
        nixpkgs-unstable.url  = "github:NixOS/nixpkgs/nixos-unstable";
        nixpkgs.url           = "github:NixOS/nixpkgs/nixos-26.11";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        home-config = {
            #url = "git+file:///home/elliana/Code/nix-home";
            url = "github:lunapageofspace/nix-home";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs@{ self, nixpkgs, ... }:
    let
        version     = "26.05";
        nixosSystem = import ./lib/nixosSystem.nix;
        mkHost = name: cfg: nixosSystem ({
            inherit inputs nixpkgs version name;
            system = "x86_64-linux";
        } // cfg);
    in {
        nixosConfigurations = {
            dixie = mkHost "dixie" {
                primaryUser = "elliana";
                users = [ modules/users/elliana.nix ];
                extraModules = [ modules/gaming ];
                hardware = { vmguest = true; };
                extra    = { yubikey = true; };
                desktop  = "plasma";
            };
            legion = mkHost "legion" {
                primaryUser = "elliana";
                users = [ modules/users/elliana.nix ];
                extraModules = [ modules/gaming modules/ml ];
                hardware = { vmguest = true; hypervisor = true; gaming = true; };
                extra    = { yubikey = true; fullDesktop = true; };
                desktop  = "plasma";
            };
            mnemosyne = mkHost "mnemosyne" {
                primaryUser = "nixos";
                hardware = { liveiso = true; vmguest = true; };
                extra    = { yubikey = true; };
                desktop  = "hyprland";
            };
            mediapi = mkHost "mediapi" {
                system = "aarch64-linux";
                primaryUser = "media";
                users = [
                    modules/users/media.nix
                    modules/users/elliana.nix
                ];
                extraModules = [ modules/mediacenter ];
                extraSpecialArgs = { inherit (inputs) nixos-raspberrypi; };
                desktop  = "hyprland";
            };
        };
        packages."aarch64-linux" = {
            mediapi-sdImage = self.nixosConfigurations.mediapi.config.system.build.sdImage;
        };
        checks."x86_64-linux" = {
            legion     = self.nixosConfigurations.legion.config.system.build.toplevel;
            mnemosyne   = self.nixosConfigurations.ephemera.config.system.build.isoImage;
        };
        formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;
    };
}
