{ inputs, ... }: {
    imports = builtins.concatMap inputs.parts.import.list [
        ../system
        ../lib
    ];
}
