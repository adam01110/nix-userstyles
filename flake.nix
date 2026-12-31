{
  description = "Small flake library for generating Firefox userstyles from the upstream Catppuccin themes, then remapping them to any Base16-compatible palette.";

  inputs = {
    empty = {
      url = "file:///dev/null";
      flake = false;
    };
    # keep-sorted start block=yes newline_separated=yes
    catppuccin-userstyles.follows = "empty";

    discord-userstyle.follows = "empty";

    flake-parts.follows = "empty";

    import-tree.follows = "empty";

    nix-colors.follows = "empty";

    nixpkgs.follows = "empty";

    tangled-catppuccin.follows = "empty";

    treefmt-nix.follows = "empty";
    # keep-sorted end
  };

  outputs = {self, ...} @ args: let
    inputs =
      (import ./.tack {
        overrides = args.tackOverrides or {};
        flakeInputs = args;
      })
      // {
        self = self // {inherit inputs;};
      };
  in
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;
      imports = [(inputs.import-tree ./nix/modules)];
    };
}
