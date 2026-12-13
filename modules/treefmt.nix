{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem = _: {
    treefmt = {
      # Tack owns its generated resolver and lock file.
      settings.global.excludes = [".envrc" ".tack/default.nix" ".tack/pins.lock.json"];

      programs = {
        # keep-sorted start
        alejandra.enable = true;
        deadnix.enable = true;
        nixf-diagnose.enable = true;
        statix.enable = true;
        # keep-sorted end

        biome.enable = true;

        # keep-sorted start
        yamlfmt.enable = true;
        yamllint.enable = true;
        # keep-sorted end

        rumdl-format.enable = true;

        keep-sorted.enable = true;
      };
    };
  };
}
