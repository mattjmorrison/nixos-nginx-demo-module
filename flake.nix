{
  description = "A simple NixOS module that serves a page with nginx";

  outputs = { self }: {
    nixosModules.default = ./nginx.nix;
  };
}
