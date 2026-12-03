{ self, inputs, ... }: let
    inherit (inputs) parts;

    mkFlake = _: module: let
        modules = module // {
            imports = (module.imports or []) ++ builtins.attrValues self.flakeModules;
        };
    in parts.lib.mkFlake _ modules;
in {
    flake = {
        inherit mkFlake;

        easyFlake = inputs: args: mkFlake inputs {
            imports = [
                (_:{
                    flake.global-nixosModules = if args ? globalModules then self.import.nixosModules args.globalModules _ else {};
                    flake.global-homeModules = if args ? globalHomeModules then self.import.nixosModules args.globalHomeModules _ else {};
                })
                (_:{ aria.hosts = if args ? hosts then self.lib.importHosts _ args.hosts else {}; })
                (_:{ aria.users = if args ? users then self.lib.importUsers _ args.users else {}; })
            ] ++ self.import.list (args.imports or []);
        };
    };
}
