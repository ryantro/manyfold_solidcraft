# manyfold SolidCraft

A [Manyfold](https://manyfold.app) plugin that adds [SolidCraft](https://github.com/tangency-labs/solidcraft) design files (`.sc`) as a model file type.

Without it, Manyfold ignores `.sc` files: uploads reject them, scans skip them, and when a model is moved or organised the `.sc` files are left behind. With it, `.sc` files are indexed as model files (type `model/x-solidcraft`, shown as "SolidCraft").

**Thumbnails:** SolidCraft saves a preview image inside each `.sc` (`cache/thumbnail.png`, 512×384). The plugin uses it as the file's thumbnail, the same way Manyfold handles FreeCAD files. Thumbnails need **Settings → Generate model renders** turned on, and they show the design as it was at its last save. Files without a saved preview simply get no thumbnail.

There's no interactive 3D view: the geometry inside a `.sc` is SolidCraft's own exact-surface format, not a mesh. Export a STEP (Manyfold previews STEP since 0.151.0) and/or 3MF next to each design for that.

## Install

Needs Manyfold 0.146.0 or newer (plugin support). Tested on 0.154.4 with SolidCraft 0.57.0 files.

1. Download **`manyfold_solidcraft.zip`** from the [latest release](https://github.com/ryantro/manyfold_solidcraft/releases/latest).
2. In Manyfold: **Settings → Plugins → upload** the zip (admins only), then restart Manyfold.
3. Rescan the library so existing `.sc` files are picked up. For thumbnails, turn on **Settings → Generate model renders**.

The plugin folder must be writable by Manyfold's `PUID` (solo image: inside the config volume).

**Use a zip named `manyfold_solidcraft.zip`.** Manyfold names the plugin folder after the uploaded file, so GitHub's "Source code (zip)" (`manyfold_solidcraft-0.2.0.zip`) installs into `manyfold_solidcraft-0.2.0/`, and a later version would land in a second folder and both would load. If you use the source zip, rename it to `manyfold_solidcraft.zip` first.

## Update

Upload the new `manyfold_solidcraft.zip` the same way: it overwrites the existing `manyfold_solidcraft/` folder. Then restart Manyfold.

## Uninstall

Delete the plugin's folder from the plugins directory and restart. Indexed `.sc` files then become unsupported again.

## Changelog

- 0.2.0: thumbnails from the preview image saved inside `.sc` files.
- 0.1.0: `.sc` registered as a model file type.

## License

MIT
