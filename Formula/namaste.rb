class Namaste < Formula
  desc "Learn a language from live radio with subtitles and translations"
  homepage "https://github.com/rdyv/homebrew-tap"
  url "https://github.com/rdyv/homebrew-tap/releases/download/namaste-v0.2.0/namaste-0.2.0-darwin.tar.gz"
  sha256 "771106b740cbda5d575e9c52665213da85ff8524cd503ec50ca51aa9956414e8"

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
