{
  description = "Bauhoos — a neo-brutalist theme for Forgejo";

  outputs = { self, ... }: {
    nixosModules.default = { config, lib, ... }:
      let
        cfg = config.services.forgejo-theme-bauhoos;
        forgejoCfg = config.services.forgejo;
      in {
        options.services.forgejo-theme-bauhoos = {
          enable = lib.mkEnableOption "the Bauhoos theme for Forgejo";

          setAsDefault = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Whether to set Bauhoos as the default Forgejo theme.";
          };

          customImages = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Whether to install custom favicon, logo, and noise texture SVGs.";
          };
        };

        config = lib.mkIf (cfg.enable && forgejoCfg.enable) {
          systemd.tmpfiles.rules =
            [
              "d '${forgejoCfg.customDir}/public/assets/css' 0750 ${forgejoCfg.user} ${forgejoCfg.group} - -"
              "L+ '${forgejoCfg.customDir}/public/assets/css/theme-bauhoos.css' - - - - ${./theme-bauhoos.css}"
            ]
            ++ lib.optionals cfg.customImages [
              "d '${forgejoCfg.customDir}/public/assets/img' 0750 ${forgejoCfg.user} ${forgejoCfg.group} - -"
              "L+ '${forgejoCfg.customDir}/public/assets/img/favicon.svg' - - - - ${./assets/img/favicon.svg}"
              "L+ '${forgejoCfg.customDir}/public/assets/img/logo.svg' - - - - ${./assets/img/logo.svg}"
              "L+ '${forgejoCfg.customDir}/public/assets/img/noise.svg' - - - - ${./assets/img/noise.svg}"
            ];

          services.forgejo.settings.ui = {
            THEMES = lib.mkDefault "forgejo-auto,forgejo-light,forgejo-dark,bauhoos";
          } // lib.optionalAttrs cfg.setAsDefault {
            DEFAULT_THEME = lib.mkDefault "bauhoos";
          };
        };
      };
  };
}
