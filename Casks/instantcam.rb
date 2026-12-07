cask "instantcam" do
  version "0.1.1"
  sha256 "82dd280655d58eb659831c20f7cfd2487a759bc3fb1251413fe51b2ee6523c7b"

  url "https://github.com/Raylytics/homebrew-instantcam/releases/download/v#{version}/InstantCAM-#{version}.zip",
      verified: "github.com/Raylytics/homebrew-instantcam/"
  name "Instant Cam and Markup"
  name "Instant CAM"
  desc "Menu bar camera that saves a photo in one press and marks it up"
  homepage "https://raylytics.io/instantcam"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Instant CAM.app"

  uninstall quit: "io.raylytics.instantcam"

  zap trash: [
    "~/Library/Application Scripts/io.raylytics.instantcam",
    "~/Library/Containers/io.raylytics.instantcam",
  ]
end
