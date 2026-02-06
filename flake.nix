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

          favicon = lib.mkOption {
            type = lib.types.nullOr lib.types.path;
            default = null;
            description = "Path to a custom favicon SVG. When set, overrides the bundled favicon.";
          };

          logo = lib.mkOption {
            type = lib.types.nullOr lib.types.path;
            default = null;
            description = "Path to a custom logo SVG. When set, overrides the bundled logo.";
          };

          noise = lib.mkOption {
            type = lib.types.nullOr lib.types.path;
            default = null;
            description = "Path to a custom noise texture SVG. When set, overrides the bundled noise.";
          };
        };

        config = lib.mkIf (cfg.enable && forgejoCfg.enable) {
          systemd.tmpfiles.rules =
            let
              faviconSrc = if cfg.favicon != null then cfg.favicon else ./assets/img/favicon.svg;
              logoSrc = if cfg.logo != null then cfg.logo else ./assets/img/logo.svg;
              noiseSrc = if cfg.noise != null then cfg.noise else ./assets/img/noise.svg;
            in
            [
              "d '${forgejoCfg.customDir}/public/assets/css' 0750 ${forgejoCfg.user} ${forgejoCfg.group} - -"
              "L+ '${forgejoCfg.customDir}/public/assets/css/theme-bauhoos.css' - - - - ${./theme-bauhoos.css}"
            ]
            ++ lib.optionals cfg.customImages [
              "d '${forgejoCfg.customDir}/public/assets/img' 0750 ${forgejoCfg.user} ${forgejoCfg.group} - -"
              "L+ '${forgejoCfg.customDir}/public/assets/img/favicon.svg' - - - - ${faviconSrc}"
              "L+ '${forgejoCfg.customDir}/public/assets/img/logo.svg' - - - - ${logoSrc}"
              "L+ '${forgejoCfg.customDir}/public/assets/img/noise.svg' - - - - ${noiseSrc}"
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
