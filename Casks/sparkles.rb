cask "sparkles" do
  version "0.1.0"
  sha256 "7d9f63d223b132f0d86636e7ae176f7f3f1ea4256061ed638bc19b674f3da280"

  url "https://github.com/kclejeune/sparkles/releases/download/v0.1.0/Sparkles_0.1.0_aarch64.dmg"
  name "Sparkles"
  desc "Open local RDF datasets, run SPARQL queries, and edit ontologies in the Sparkles workbench"
  homepage "https://sparkles.kclj.io/"

  depends_on macos: ">= :big_sur"
  depends_on arch: :arm64

  app "Sparkles.app"

  zap trash: [
    "~/Library/Caches/io.github.kclejeune.sparkles",
    "~/Library/Preferences/io.github.kclejeune.sparkles.plist",
    "~/Library/Saved Application State/io.github.kclejeune.sparkles.savedState",
    "~/Library/WebKit/io.github.kclejeune.sparkles",
  ]
end
