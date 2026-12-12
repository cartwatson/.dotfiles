{ ... }:

{
  imports = [
    ./cwatson
    ./wwatson.nix
    ./jgordon.nix
  ];

  users.enforceIdUniqueness = true;
}

