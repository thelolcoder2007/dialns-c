{
  description = "DialNS in C, originally written by Koenvh";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage (
        {
          stdenv,
          lib,
          pjsip,
          pkg-config,
          ...
        }:
        stdenv.mkDerivation (finalAttrs: {
          pname = "dialns";
          version = "0.0.1";
          src = ./.;
          nativeBuildInputs = [
            pjsip
            pkg-config
          ];
          buildInputs = [ pjsip ];

          installPhase = ''
            mkdir -p $out/bin
            cp main $out/bin/dialns
          '';
          meta.maintainers = with lib.maintainers; [ thelolcoder2007 ];
        })
      ) { };
    }) inputs.nixpkgs.legacyPackages;
  };
}
