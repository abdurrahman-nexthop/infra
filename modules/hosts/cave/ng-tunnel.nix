{ inputs, ... }:
{
  flake.modules.nixos."host/cave" = {
    imports = [ inputs.nh.nixosModules.ng-tunnel ];

    services.ng-tunnel.users = [ "abdurrahman" ];
  };
}
