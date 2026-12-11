require_relative "lib/manyfold_solidcraft/version"

Gem::Specification.new do |spec|
  spec.name = "manyfold SolidCraft"
  spec.version = ManyfoldSolidcraft::VERSION
  spec.authors = ["Ryan Robinson"]
  spec.homepage = "https://github.com/ryantro/manyfold_solidcraft"
  spec.summary = "Index SolidCraft (.sc) design files in Manyfold."
  spec.description = "Registers SolidCraft's native .sc files as a model file type, so Manyfold accepts them on upload, indexes them during scans and keeps them with their model when it is moved or organised."
  spec.license = "MIT"
  spec.metadata = {
    "manyfold_version" => ">= 0.146.0",
  }
end
