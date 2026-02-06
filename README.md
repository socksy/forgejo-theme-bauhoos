# Bauhoos

A neo-brutalist theme for Forgejo.

- Square corners, no border-radius
- Hard offset shadows (2-4px solid black)
- Diagonal line pattern fills (green for primary actions, indigo for secondary)
- Black navbar with crosshatch pattern and Bebas Neue type
- Base16 Bright syntax highlighting on dark code blocks
- Plus Jakarta Sans body text, JetBrains Mono for code

## NixOS (flake)

Add the flake input:

```nix
{
  inputs.bauhoos.url = "git+https://git.lovell.io/ben/forgejo-theme-bauhoos";
}
```

Import the module and enable it:

```nix
{
  imports = [ inputs.bauhoos.nixosModules.default ];

  services.forgejo-theme-bauhoos.enable = true;
}
```

### Options

| Option | Default | Description |
|--------|---------|-------------|
| `enable` | `false` | Enable the Bauhoos theme |
| `setAsDefault` | `true` | Set Bauhoos as the default theme for new users and anonymous visitors |
| `customImages` | `true` | Install custom favicon, logo, and noise texture SVGs |
| `favicon` | `null` | Path to a custom favicon SVG (overrides bundled) |
| `logo` | `null` | Path to a custom logo SVG (overrides bundled) |
| `noise` | `null` | Path to a custom noise texture SVG (overrides bundled) |

### Custom branding

The bundled logo and favicon are copyrighted. To use your own:

```nix
{
  services.forgejo-theme-bauhoos = {
    enable = true;
    favicon = ./my-favicon.svg;
    logo = ./my-logo.svg;
  };
}
```

## Manual installation

Copy `theme-bauhoos.css` into your Forgejo custom directory:

```
$FORGEJO_CUSTOM/public/assets/css/theme-bauhoos.css
```

Optionally copy the custom assets from `assets/img/` into:

```
$FORGEJO_CUSTOM/public/assets/img/
```

Register the theme in `app.ini`:

```ini
[ui]
THEMES = forgejo-auto,forgejo-light,forgejo-dark,bauhoos
DEFAULT_THEME = bauhoos
```

Restart Forgejo for changes to take effect.

## License

AGPL-3.0 — see [LICENSE](LICENSE).

The logo and favicon SVGs (`assets/img/logo.svg`, `assets/img/favicon.svg`) are All Rights Reserved.
