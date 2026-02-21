{ config, pkgs, atomi, user_config, upstream, adminpkgs, ... }:

let
  linux = import ./home-template-linux.nix {
    inherit config pkgs atomi user_config;
  };
in
let
  darwin = import ./home-template-darwin.nix {
    inherit config pkgs atomi user_config;
  };
in
let outputs = (if user_config.kernel == "linux" then linux else darwin); in
let upstream_result = upstream.mutate { inherit outputs user_config; nixpkgs = pkgs; }; in
let admin_mutate = import "${adminpkgs}/default.nix"; in
admin_mutate {
  nixpkgs = pkgs;
  outputs = upstream_result;
  system = "${user_config.arch}-${user_config.kernel}";
}
