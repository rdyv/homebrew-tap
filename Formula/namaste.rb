class Namaste < Formula
  desc "Learn a language from live radio with subtitles and translations"
  homepage "https://github.com/rdyv/homebrew-tap"
  url "https://github.com/rdyv/homebrew-tap/releases/download/namaste-v0.2.0/namaste-0.2.0-darwin.tar.gz"
  sha256 "43267545406986af2c43245232e370cefa9913875188ecb6c55b34af2af2a4b7"

  depends_on "ffmpeg"
  depends_on :macos
  depends_on "whisper.cpp"

  def install
    bin.install "namaste"
  end

  test do
    assert_match "how far back you can go", shell_output("#{bin}/namaste -h 2>&1")
  end
end
