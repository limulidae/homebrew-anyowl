class Anyowl < Formula
  desc "Lets any app use the AI you already have"
  homepage "https://github.com/limulidae/AnyOwl"
  version "0.2.0"
  license "Apache-2.0"

  on_linux do
    on_arm do
      url "https://github.com/limulidae/AnyOwl/releases/download/v#{version}/anyowl-linux-arm64.tar.gz"
      sha256 "fc9bceee80efb9fcc6bb8e9e911c8e2299723729aea3f63fb6277d7603254c63"
    end

    on_intel do
      url "https://github.com/limulidae/AnyOwl/releases/download/v#{version}/anyowl-linux-amd64.tar.gz"
      sha256 "1bd65a9e444d4e62b1d3387d619bca1d3a3de30681ff97bab4ab6aba1f932f6c"
    end
  end

  def install
    bin.install "anyowl"
  end

  # AnyOwl starts itself at sign-in, as it does however it came. There is no second service beside that one.
  def caveats
    <<~EOS
      AnyOwl is not running yet. Open it once:
        anyowl
      It then runs, starts when you sign in, and its page opens in your browser.
      A newer version comes with Homebrew:
        brew upgrade anyowl
        anyowl restart
    EOS
  end

  test do
    assert_match "anyowl #{version}", shell_output("#{bin}/anyowl version")
  end
end
