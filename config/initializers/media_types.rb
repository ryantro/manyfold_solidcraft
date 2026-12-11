# SolidCraft designs (https://github.com/tangency-labs/solidcraft): native .sc files (a zip inside).
# Registered as a model file, like Fusion .f3d or FreeCAD .fcstd, so uploads accept them, scans index
# them, and moving/organising a model carries them along. No preview: Manyfold can't render .sc, so
# keep a STEP/3MF export next to each design.
# There's no IANA type for .sc, hence the x- type.
MediaType.register("model/x-solidcraft", :sc, category: :model) # i18n-tasks-use t("media_types.sc")
