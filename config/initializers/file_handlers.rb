# Load the handler before Manyfold's own after_initialize (config/initializers/file_handlers.rb)
# builds FileHandlers::ALL_HANDLERS from the classes under FileHandlers. Engine blocks run first.
Rails.application.config.after_initialize do
  require_relative "../../lib/thumbnailers/solidcraft"
  require_relative "../../lib/file_handlers/solidcraft_thumbnail_extractor"
end
