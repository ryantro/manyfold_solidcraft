# manyfold SolidCraft

A [Manyfold](https://manyfold.app) plugin that adds [SolidCraft](https://github.com/tangency-labs/solidcraft) design files (`.sc`) as a model file type.

Without it, Manyfold ignores `.sc` files: uploads reject them, scans skip them, and when a model is moved or organised the `.sc` files are left behind. With it, `.sc` files are indexed as model files (type `model/x-solidcraft`, shown as "SolidCraft").

Manyfold can't render `.sc`, so there's no preview. Export a STEP (Manyfold previews STEP since 0.151.0) and/or 3MF next to each design.

## Install

Needs Manyfold 0.146.0 or newer (plugin support). Tested on 0.154.4.

1. Zip this folder (the zip's top level is the folder with `manyfold_solidcraft.gemspec`).
2. In Manyfold: **Settings → Plugins → upload** the zip (admins only), then restart Manyfold.
3. Rescan the library so existing `.sc` files are picked up.

The plugin folder must be writable by Manyfold's `PUID` (solo image: inside the config volume).

## Uninstall

Delete the plugin's folder from the plugins directory and restart. Indexed `.sc` files then become unsupported again.

## License

MIT
