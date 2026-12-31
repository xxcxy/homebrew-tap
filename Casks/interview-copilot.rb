# frozen_string_literal: true

cask "interview-copilot" do
  version "0.2.0"
  sha256 "2660f0c3af685176f51ddb8aa7fa2ca0156744efa1dd1e591de031e7ab2239d1"

  url "https://github.com/xxcxy/homebrew-tap/releases/download/interview-copilot-v#{version}/InterviewCopilot-v#{version}-universal.zip"
  name "Interview Copilot"
  desc "Native macOS app that listens to live interviews and suggests grounded answers"
  homepage "https://github.com/xxcxy/homebrew-tap"

  depends_on macos: :sonoma

  app "Interview Copilot.app"

  zap trash: [
    "~/Library/Application Support/InterviewCopilot",
    "~/Library/Preferences/com.interviewcopilot.app.plist",
  ]

  caveats do
    <<~EOS
      Interview Copilot is signed with an ad-hoc certificate, so macOS Gatekeeper
      will block it on first launch.

      To allow it to run, either:
        • Right-click the app in /Applications, choose "Open", then click "Open"
          in the dialog, or
        • Remove the quarantine attribute:
            xattr -dr com.apple.quarantine "/Applications/Interview Copilot.app"

      For live call-audio capture, you'll also need BlackHole 2ch:
        brew install --cask blackhole-2ch
    EOS
  end
end
