{ inputs, ... }:

{
  users.users.elie = {
    isNormalUser = true;
    description = "Elie";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  home-manager = {
    users.elie = import ./home.nix;
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
  };
}
