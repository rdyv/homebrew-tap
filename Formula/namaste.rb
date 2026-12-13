class Namaste < Formula
  desc "Learn a language from live radio with subtitles and translations"
  homepage "https://github.com/rdyv/homebrew-tap"
  url "https://github.com/rdyv/homebrew-tap/releases/download/namaste-v1.0.0/namaste-1.0.0-darwin.tar.gz"
  sha256 "4e6b4b0284739a466805ceb6c48fea07f66497050319278e5e5ccf85d499e696"

  depends_on "ffmpeg"
  depends_on :macos
  depends_on "whisper.cpp"

  def install
    bin.install "namaste"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/namaste --version")
  end
end
