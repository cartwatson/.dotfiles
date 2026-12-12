{
  description = "NixOS config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    nixos-hardware.url = "github:NixOS/nixos-hardware";
    nixos-hardware.inputs.nixpkgs.follows = "nixpkgs";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    defcon-wifi.url = "github:NixVegas/dcwifi/dc34";
    defcon-wifi.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    nixos-hardware,
    disko,
    defcon-wifi,
    sops-nix,
    nix-minecraft,
    ...
  }:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";

      pkgs = import nixpkgs { inherit system; };
    in {
      # Define the NixOS configurations
      # https://github.com/Electrostasy/dots/blob/0eb9d91d517d74b7f0891bff5992b17eb50f207c/flake.nix#L102-L121
      nixosConfigurations = lib.pipe ./hosts [
        builtins.readDir

        (lib.mapAttrs (name: _value:
          lib.nixosSystem {
            specialArgs = {
              inherit self;
              inherit nix-minecraft;
              pkgs-unstable = import nixpkgs-unstable {
                config.allowUnfree = true;
                inherit system;
              };
            };

            modules = [
              { networking.hostName = name; }

              disko.nixosModules.disko
              sops-nix.nixosModules.sops
              defcon-wifi.nixosModules.default

              ./hardware
              ./hosts/${name}
              ./modules
              ./profiles
              ./users
            # TODO: find a better way here, because this is way too ugly (and WACK)
            ] ++ (lib.lists.optionals (name == "mercury" || name == "artemis") [
              nixos-hardware.nixosModules.lenovo-thinkpad-t480s
            ]);
          }
        ))
      ];

      # export modules for others to pull in
      nixosModules = {
        desktop = {
          imports = [
            ./modules/desktop
            ./modules/editors/tmux
            ./modules/editors/helix
            ./modules/networking/tailscale.nix
            ./profiles/common/base.nix
            ./profiles/desktop.nix
          ];
        };
        laptop = {
          imports = [
            ./profiles/laptop.nix
          ];
        };
      };

      # export package lists for non-NixOS consumers (e.g. buildEnv)
      lib.lspPackages = import ./modules/editors/helix/lsp-packages.nix;

      # nix develop .#network-debug
      devShells.${system} = {
        network-debug = pkgs.mkShell {
          name = "network-debug";
          packages = with pkgs; [
            busybox # contains: telnet, traceroute
            dig
            nmap
            tcpdump
            tshark
            unixtools.arp
            wireshark
          ];

          shellHook = ''
            # hype myself up so I actually want to fix things
            echo "YUH NETWORKING TIME LFG"
          '';
        };
      };
    };
}
