{
  description = "Nixiana historical facsimile publishing";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forSystems = f: nixpkgs.lib.genAttrs systems
        (system: f (import nixpkgs { inherit system; }));
    in {
      packages = forSystems (pkgs:
        let
          proof = pkgs.runCommand "nixiana-en-proof" {
            nativeBuildInputs = [ pkgs.typst ];
          } ''
            mkdir -p "$out"
            typst compile --root ${self} --ignore-system-fonts ${self}/editions/en/proof.typ "$out/nixiana-en-proof.pdf"
            test -s "$out/nixiana-en-proof.pdf"
          '';
        in { en-proof = proof; default = proof; });
      checks = forSystems (pkgs: {
        en-proof = self.packages.${pkgs.stdenv.hostPlatform.system}.en-proof;
      });
      devShells = forSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.typst pkgs.poppler_utils ];
        };
      });
    };
}
