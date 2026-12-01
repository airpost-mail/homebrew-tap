# frozen_string_literal: true

# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Airpost contributors
#
# The airpost-mail/homebrew-tap cask for the desktop app: the zips desktop-build-macos.yml builds
# (Airpost-AppleSilicon.zip, Airpost.zip for Intel), from a `desktop-v<version>` GitHub release.
# scripts/bump.sh --cask sets the version and checksums.
cask "airpost" do
  arch arm: "-AppleSilicon"

  version "0.1.3"
  sha256 arm:   "e3e9a74c02fd67bf0b996c50a32b01c8b0c7045eba39884a3964d89cb15a0a50",
         intel: "0059b09014175898bd92cdb365dd97835d9549fb3e1b6f2d9e3f4aa2d8585caa"

  url "https://github.com/airpost-mail/airpost/releases/download/desktop-v#{version}/Airpost#{arch}.zip"
  name "Airpost"
  desc "Email client with a local sync engine"
  homepage "https://github.com/airpost-mail/airpost"

  livecheck do
    url :homepage
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :monterey

  app "Airpost.app"

  zap trash: [
    "~/Library/Application Support/Airpost",
    "~/Library/Caches/com.airpost.airpost",
    "~/Library/Caches/com.airpost.airpost.ShipIt",
    "~/Library/HTTPStorages/com.airpost.airpost",
    "~/Library/Preferences/com.airpost.airpost.plist",
    "~/Library/Saved Application State/com.airpost.airpost.savedState",
  ]

  # The app bundles the airpost command and links it from Preferences > General; the `airpost`
  # formula installs the same programs standalone.
  caveats <<~EOS
    Airpost isn't notarized by Apple yet, so macOS blocks it the first time you
    open it. Open System Settings > Privacy & Security and click Open Anyway.

    To use the airpost command, click Install next to it in Airpost's
    Preferences > General, or install it on its own with:
      brew install airpost-mail/tap/airpost
  EOS
end
