{ ... }:

{
    flake.osModules.appimage = { ... }: {
        programs.appimage = {
            enable = true;
            binfmt = true;
        };
    };
}
