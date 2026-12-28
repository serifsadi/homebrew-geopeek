cask "geopeek" do
  version "1.0.1"
  sha256 "2cd895147a27e43d5eeb37b4d7e9dcee8f0f5e8e49c1b20f8c76f7422904167f"

  url "https://github.com/serifsadi/geopeek/releases/download/v#{version}/GeoPeek-#{version}.dmg"
  name "GeoPeek"
  desc "Quick Look previews for GeoJSON, KML, KMZ, and GPX files"
  homepage "https://geopeek.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "GeoPeek.app"

  zap trash: [
    "~/Library/Application Scripts/dev.serifsadi.GeoPeek",
    "~/Library/Application Scripts/dev.serifsadi.GeoPeek.GeoPeekExtension",
    "~/Library/Application Scripts/dev.serifsadi.GeoPeek.GeoPeekThumbnailExtension",
    "~/Library/Containers/dev.serifsadi.GeoPeek",
    "~/Library/Containers/dev.serifsadi.GeoPeek.GeoPeekExtension",
    "~/Library/Containers/dev.serifsadi.GeoPeek.GeoPeekThumbnailExtension",
    "~/Library/Preferences/dev.serifsadi.GeoPeek.plist",
  ]
end
