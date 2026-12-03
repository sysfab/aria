{ inputs, ... }: inputs.parts.import { override = self: {
    nixosModules = dir: args:
        builtins.concatMap (m: builtins.attrValues (m.flake.nixosModules or {}))
        (self.callList args dir);

    homeModules = dir: args:
        builtins.concatMap (m: builtins.attrValues (m.flake.homeModules or {}))
        (self.callList args dir);
}; }
