# frozen_string_literal: true

# This file is rendered by .github/workflows/publish-cask.yml from the latest
# final Peasant release. DO NOT EDIT: change templates/peasant.rb.tmpl instead.
cask "peasant" do
  version "0.47.2"

  on_macos do
    on_arm do
      sha256 "79f5cf50bc7aa27a87e86fbf53f4be335c08003f2509c0bf3b1063f8f9850c55"
      url "https://github.com/peasant-labs/peasant/releases/download/v#{version}/peasant_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "e849e6e30dd10ea1661bc192f5c8737e6e9dc170a5b838365bb227fc6dc21292"
      url "https://github.com/peasant-labs/peasant/releases/download/v#{version}/peasant_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "04f3d5105e9f9f45e6ca9917688163f8ba2f0350b028a50b821e89646813830a"
      url "https://github.com/peasant-labs/peasant/releases/download/v#{version}/peasant_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5b8dd9dda362f5e75e8478e8f34654cdba613f64c64682fa22b25b08e50e300b"
      url "https://github.com/peasant-labs/peasant/releases/download/v#{version}/peasant_#{version}_linux_amd64.tar.gz"
    end
  end

  name "peasant"
  desc "Agent-session ingest, analytics, and publishing CLI"
  homepage "https://github.com/peasant-labs/peasant"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "peasant"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "peasant"], chdir: "."
    end
  end

  zap :not_required
end
