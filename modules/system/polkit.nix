{ ... }:

{
    flake.osModules.polkit = { ... }: {
        security.soteria.enable = true;
    };
}
