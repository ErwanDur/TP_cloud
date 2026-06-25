{
  description = "TP Cloud — Terraform S3 + EC2 with DevSecOps tooling";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, git-hooks }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      nixpkgsConfig = {
        allowUnfree = true;
        permittedInsecurePackages = [ "python3.13-ecdsa-0.19.2" ];
      };
    in
    {
      checks = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; config = nixpkgsConfig; }; in
        {
          pre-commit-check = git-hooks.lib.${system}.run {
            src = ./.;
            hooks = {
              commitlint = {
                enable = true;
                stages = [ "commit-msg" ];
                entry = "${pkgs.commitlint}/bin/commitlint --edit";
                language = "system";
              };
            };
          };
        });

      devShells = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; config = nixpkgsConfig; }; in
        {
          default = pkgs.mkShell {
            inherit (self.checks.${system}.pre-commit-check) shellHook;
            packages = with pkgs; [
              terraform
              infracost
              checkov
              commitlint
            ];
          };
        });
    };
}
