# Thumbnail for SolidCraft .sc files: uses the preview PNG that SolidCraft saves inside the file,
# like Manyfold's FreecadThumbnailExtractor does for FreeCAD .FCStd.
class FileHandlers::SolidcraftThumbnailExtractor < FileHandlers::Base
  # i18n-tasks-use t("file_handlers.handlers.solidcraft_thumbnail_extractor")

  ENVIRONMENTS = [:thumbnail].freeze
  INPUT_TYPES = [Mime[:sc]].freeze

  def self.priority
    30
  end

  def self.thumbnailer
    Thumbnailers::Solidcraft
  end
end
