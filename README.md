# nixos-nginx-demo-module

A small NixOS module that enables nginx and serves a "Hello" page on `localhost`.

## Usage

Add this repo as an input in your system's `flake.nix` and include the module:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  inputs.nginx.url = "github:mattjmorrison/nixos-nginx-demo-module";

  outputs = { nixpkgs, nginx, ... }: {
    nixosConfigurations.<hostname> = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        nginx.nixosModules.default
      ];
    };
  };
}
```

Then rebuild and check the page:

```bash
sudo nixos-rebuild switch
curl localhost
```

## What it configures

- `services.nginx.enable = true`
- a `localhost` virtual host serving a single `index.html`

## Updating

`flake.lock` pins the exact commit of this repo. To pull in newer commits:

```bash
nix flake update nginx
```

## Requirements

- NixOS with flakes enabled
