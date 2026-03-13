class Ugh < Formula
  desc "Pipe any error message. Get a human explanation."
  homepage "https://github.com/0xD8C4A475/ugh"
  version "0.1.0"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/0xD8C4A475/ugh/releases/download/v0.1.0/ugh_0.1.0_darwin_arm64.tar.gz"
      sha256 "ecd3619df441952e33316e8385b86990d85c9e54fee68cd85371c57d5ced7829"
    end
    on_intel do
      url "https://github.com/0xD8C4A475/ugh/releases/download/v0.1.0/ugh_0.1.0_darwin_amd64.tar.gz"
      sha256 "c11a36bc949b04655e6c2ebbdcccc0238b7f12c3df2c968cbda1baa92a0453cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xD8C4A475/ugh/releases/download/v0.1.0/ugh_0.1.0_linux_arm64.tar.gz"
      sha256 "bf0117906ce6bf0ef48592e3249358cf9acb12349a9940b6dd6150d14ba550de"
    end
    on_intel do
      url "https://github.com/0xD8C4A475/ugh/releases/download/v0.1.0/ugh_0.1.0_linux_amd64.tar.gz"
      sha256 "3f6e2e27651a33cb62f34f1d232e4d8336a2234434f39589ce8ff9fc397ee080"
    end
  end

  def install
    bin.install "ugh"
  end

  test do
    assert_match "ugh error database", shell_output("#{bin}/ugh --stats")
  end
end
