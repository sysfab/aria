{
    description = "Minimalistic NixOS configuration";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        anyrun.url = "github:anyrun-org/anyrun";

        parts = {
            url = "github:nix-aria/parts";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        hjem = {
            url = "github:feel-co/hjem";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nix-index-database = {
            url = "github:nix-community/nix-index-database";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        zen-browser = {
            url = "github:youwen5/zen-browser-flake";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs @ { self, parts, ... }: let
        flake-options = { ... }: {
            options.flake = parts.lib.mkSubmoduleOptions {
                osModules   = parts.opts.modules {};
                homeModules = parts.opts.modules {};
                lib         = parts.opts.any {};
            };
        };

        mkFlake = args: module: parts.lib.mkFlake args {
            imports = [ flake-options module ];
        };
    in
        mkFlake { inherit inputs; } {
            imports = parts.import ./modules;

            flake = {
                inherit parts;

                lib = {
                    inherit (parts) import;
                    inherit mkFlake;
                };

                modules = {
                    system = [
                        inputs.hjem.nixosModules.default
                        inputs.nix-index-database.nixosModules.default
                        {
                            hjem = {
                                clobberByDefault = true;
                                linker = null;
                            };
                        }
                    ] ++ builtins.attrValues self.osModules;

                    home = builtins.attrValues self.homeModules;
                };
            };
        };
}
