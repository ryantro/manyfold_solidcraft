# Reads cache/thumbnail.png from a SolidCraft .sc file (a zip). SolidCraft writes it on save
# (512x384 PNG); files saved without a cache have none, and then there's simply no thumbnail.
class Thumbnailers::Solidcraft
  THUMBNAIL_PATH = "cache/thumbnail.png"
  MAX_SIZE = 10 * 1024 * 1024
  PNG_SIGNATURE = "\x89PNG\r\n\x1A\n".b

  def initialize(file:, record:)
    @file = file
    @record = record
  end

  def call
    thumbnail = nil
    Archive::Reader.open_filename(@file.path) do |reader|
      reader.each_entry do |entry|
        next unless entry.pathname == THUMBNAIL_PATH
        next if entry.size > MAX_SIZE
        Dir.mktmpdir do |dir|
          reader.extract(entry, Archive::EXTRACT_SECURE, destination: dir)
          thumbnail = File.binread(File.join(dir, THUMBNAIL_PATH))
        end
      end
    end
    thumbnail&.start_with?(PNG_SIGNATURE) ? {render: StringIO.new(thumbnail)} : {}
  end
end
