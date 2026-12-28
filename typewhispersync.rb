# frozen_string_literal: true

cask "typewhispersync" do
  version "1.0.0"
  sha256 "d3c6b9f0219e1695bba01766cd240f05abb2d124bbcb67073e3b70a00090beff"

  url "https://github.com/xxcxy/homebrew-tap/releases/download/v#{version}/TypeWhisperSync-v#{version}-universal.zip"
  name "TypeWhisper Sync"
  desc "Menu bar app that syncs TypeWhisper dictation history to an English review server"
  homepage "https://github.com/xxcxy/typewhisper-sync"

  depends_on macos: ">= :ventura"

  app "TypeWhisperSync.app"

  zap trash: [
    "~/Library/Preferences/com.typewhisper.english-review-sync.plist",
  ]
end