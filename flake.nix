{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    #home-manager = {
     # url = "github:nix-community/home-manager/release-26.05";
      #inputs.nixpkgs.follows = "nixpkgs";
#    };
    daeuniverse.url = "github:daeuniverse/flake.nix";
  };

  outputs = { self, nixpkgs, ... } @ inputs: {
    nixosConfigurations.baka = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ 
        ./configuration.nix 
#	home-manager.nixosModules.default
 #       {
#	  home-manager = {
 #             useGlobalPkgs = true;
  #            useUserPackages = true;
   #           users.baka = ./home.nix; # replace <USERNAME> with your actual username
    #        };
#	}
        inputs.daeuniverse.nixosModules.dae
        inputs.daeuniverse.nixosModules.daed
      ];
    }; 


  };
}
