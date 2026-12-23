{
  description = "WireGuard client that exposes itself as a SOCKS5/HTTP proxy";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachSystem
      [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ]
      (system: {
        packages.default = nixpkgs.legacyPackages.${system}.callPackage ./nix/wireproxy.nix {
          version = self.shortRev or self.dirtyShortRev or "dev";
        };
      });
}
