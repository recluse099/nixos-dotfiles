{
  description = "Generic Rocq/Coq devShell with Stdlib + stdpp";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          rocq-core
          rocqPackages.coq-lsp
          rocqPackages.stdlib
          rocqPackages.stdpp
        ];
      };
    };
}
