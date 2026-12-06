# Template for the Homebrew tap formula (owner/homebrew-macdoc, Formula/macdoc.rb).
# Filled in for v0.2.0 (values from the release's checksums.txt). For the next release, update version and both sha256 values; see docs/release/releasing.md.
class Macdoc < Formula
  desc "Safe, local-first macOS CLI that explains why a Mac is full and slow"
  homepage "https://github.com/sagnik26/macdoc"
  version "0.2.0" # e.g. 0.1.0, without the v
  license "MIT" # matches LICENSE (MIT)

  on_arm do
    url "https://github.com/sagnik26/macdoc/releases/download/v0.2.0/macdoc_0.2.0_darwin_arm64.tar.gz"
    sha256 "e7257e5cb77fd6398302ce8e44bd9ad301f2a38dbedc287ce6bd77c5348a9ce0"
  end
  on_intel do
    url "https://github.com/sagnik26/macdoc/releases/download/v0.2.0/macdoc_0.2.0_darwin_amd64.tar.gz"
    sha256 "65660598a6f235c03c78bd5794507a71b238335c3d78b0fd8ba317cb0de99ecd"
  end

  depends_on :macos

  def install
    bin.install "macdoc"
    bin.install "macdoc-ask" if File.exist?("macdoc-ask") # the helper behind `macdoc ask`
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/macdoc version")
  end
end
