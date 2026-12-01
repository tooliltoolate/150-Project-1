{
  description = " environment, built on codingenv";

  inputs.codingenv.url = "path:/home/ftl2/Projects/acads/codingenv";

  outputs = { self, codingenv }:
    let
      supportedSystems = [ "x86_64-linux" ];
      forEachSupportedSystem = f: codingenv.inputs.nixpkgs.lib.genAttrs supportedSystems (system: f {
        inherit system;
        pkgs = codingenv.inputs.nixpkgs.legacyPackages.${system};
      });
    in
    {
      devShells = forEachSupportedSystem ({ pkgs, system }: {
        default = pkgs.mkShell {
          inputsFrom = [ codingenv.devShells.${system}.default ];
          packages = [
            (pkgs.writeShellScriptBin "krun" ''klangb run --dialect pure-hm "$@"'')
          ];
        };
      });
    };
}
