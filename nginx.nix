{ pkgs, ... }:

{

  services.nginx = {
    enable = true;
    virtualHosts."localhost".root =
      pkgs.writeTextDir "index.html" "<h1>Hello from Nixos!</h1>";
  };

}
