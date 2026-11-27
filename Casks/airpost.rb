# frozen_string_literal: true

# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Airpost contributors
#
# The airpost-mail/homebrew-tap cask for the desktop app: the zips desktop-build-macos.yml builds
# (Airpost-AppleSilicon.zip, Airpost.zip for Intel), from a `desktop-v<version>` GitHub release.
# scripts/bump.sh --cask sets the version and checksums.
cask "airpost" do
  arch arm: "-AppleSilicon"

  version "0.1.1"
  sha256 arm:   "bd5022d376b5f41752d2719bd7c0c81dd9ddf9f443644abb02e05a6930712f26",
         intel: "9296772539aaa5219a8ec3a30b75356bc32ba0347f78a4f16d9dc9558f6a317a"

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
