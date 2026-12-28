# typed: false
# frozen_string_literal: true

class Openusage < Formula
  desc "Monitor your AI coding tool quotas from a single TUI dashboard"
  homepage "https://openusage.sh"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/janekbaraniewski/openusage/releases/download/v0.27.0/openusage_0.27.0_darwin_arm64.tar.gz"
      sha256 "6d861e331e4baeeb0d72dcc9d476efe676d376ba607e5b97bae4d9cf5b52a11c"
    else
      url "https://github.com/janekbaraniewski/openusage/releases/download/v0.27.0/openusage_0.27.0_darwin_amd64.tar.gz"
      sha256 "3f1ef51957079fc67d9a8e4e49e8070aa3b50af0e0341f6912bcc67fe281811d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/janekbaraniewski/openusage/releases/download/v0.27.0/openusage_0.27.0_linux_arm64.tar.gz"
      sha256 "76ac361a9b9ea279fb1e6973e282301289f67aaeba4d05e4bbda6b779cd857ee"
    else
      url "https://github.com/janekbaraniewski/openusage/releases/download/v0.27.0/openusage_0.27.0_linux_amd64.tar.gz"
      sha256 "835d0c397e1f3a7318227db1fe7dd7e38bffd5c4b2719c4280c01190dd26227c"
    end
  end

  def install
    bin.install "openusage"
  end

  def caveats
    <<~EOS
      Homebrew 6.0+ requires third-party taps to be trusted. A trust grant
      only covers the formula version it was made for, so each `brew update`
      that bumps openusage can leave the keg installed-but-unlinked
      ("command not found" until you run `brew link`).

      Trust the whole tap once to keep openusage linked across upgrades:

        brew trust janekbaraniewski/tap

      See https://docs.brew.sh/Tap-Trust for details.
    EOS
  end

  test do
    assert_match "openusage", shell_output("#{bin}/openusage --version 2>&1", 0)
  end
end
