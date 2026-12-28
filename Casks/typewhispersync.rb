# frozen_string_literal: true

cask "typewhispersync" do
  version "1.0.2"
  sha256 "fd5d25607a6f00ce2e5bcfe3dd71fd99afcde182bd1952a20452c6054b96c530"

  url "https://github.com/xxcxy/homebrew-tap/releases/download/v#{version}/TypeWhisperSync-v#{version}-universal.zip"
  name "TypeWhisper Sync"
  desc "Menu bar app that syncs TypeWhisper dictation history to an English review server"
  homepage "https://github.com/xxcxy/homebrew-tap"

  depends_on macos: :sonoma

  app "TypeWhisperSync.app"

  zap trash: "~/Library/Application Support/TypeWhisperSync"

  caveats do
    <<~EOS
      TypeWhisper Sync is signed with an ad-hoc certificate, so macOS Gatekeeper
      will block it on first launch.

      To allow it to run, either:
        • Right-click the app in /Applications, choose "Open", then click "Open"
          in the dialog, or
        • Remove the quarantine attribute:
            xattr -dr com.apple.quarantine /Applications/TypeWhisperSync.app

      This is only necessary once, per app, until you trust the developer.
    EOS
  end
end