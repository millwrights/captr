cask "captr" do
  version "0.3.1"
  sha256 "564d68803758cf97394a8024ebef695bf15ddae25bee45581edc9c0c48c3a165"

  url "https://github.com/millwrights/captr/releases/download/v#{version}/Captr-v#{version}.zip"
  name "Captr"
  desc "Open-source screenshot & annotation app for macOS"
  homepage "https://github.com/millwrights/captr"

  app "Captr.app"

  zap trash: [
    "~/Library/Application Support/Captr",
    "~/Library/Preferences/com.millwrights.captr.plist",
  ]

  caveats <<~EOS
    Captr needs Screen Recording permission to capture your screen. Grant it under:

      System Settings → Privacy & Security → Screen Recording

    You may need to launch Captr once (and quit/relaunch) before it appears in
    that list. Scrolling capture additionally needs Accessibility permission.
  EOS
end
