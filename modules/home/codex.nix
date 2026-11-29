{ pkgs, inputs, ... }:

let
  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.system;
  };
in
{
  home.packages = [ unstable.codex ];
}
