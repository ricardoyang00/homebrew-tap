cask "ezcontrol" do
    version "1.1.0"
    sha256 "4b6d6e05adbfb0f7cade5e17c6cf245046b37e1ed6b48a2232bfc6260322acc9"
    url "https://github.com/ricardoyang00/ezcontrol/releases/download/v#{version}/EZControl.dmg"
    name "EZControl"
    desc "Turn your phone into a trackpad and slide remote for your Mac"
    homepage "https://github.com/ricardoyang00/ezcontrol"
    depends_on macos: ">= :ventura"
    # Updates itself with Sparkle; `brew upgrade --greedy` also works.
    auto_updates true
    app "EZControl.app"
    postflight do
        # Not notarized (no Apple Developer Program): clear quarantine so Gatekeeper lets it open.
        system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/EZControl.app"]
    end
    uninstall quit: "com.ezcontrol.app"
    zap trash: [
        "~/Library/Preferences/com.ezcontrol.app.plist",
        "~/Library/Caches/com.ezcontrol.app",
        "~/Library/HTTPStorages/com.ezcontrol.app",
    ]
    caveats <<~EOS
        EZControl needs Accessibility access to move the pointer:
          System Settings > Privacy & Security > Accessibility > enable EZControl
    EOS
end
