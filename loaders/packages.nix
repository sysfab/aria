{ inputs, ... }: let
    module = { lib, config, ...}: {
        options.packages = lib.mkOption {
            type = lib.types.lazyAttrsOf lib.types.raw;
            default = {};
        };

        config.flake = {
            nixosModules.packages = {
                imports = lib.mapAttrsToList
                    (_: p: p.module or {})
                    config.packages;
            };

            homeModules.packages = {
                imports = lib.mapAttrsToList
                    (_: p: p.homeModule or {})
                    config.packages;
            };
        };
    };
in {
    imports = [ module ] ++ (inputs.parts.import {
        filter = path:
            (path.isFile && path.name == "main.nix")
            || path.isDirectory;
    }).list ../packages;

    flake.flakeModules.packages = module;
}
