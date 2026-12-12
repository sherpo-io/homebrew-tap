# The Homebrew formula for the tap, filled in by the publishing step: VERSION and SHA256 come from the npm tarball.
class Sherpo < Formula
  desc "Run your Sherpo business from the terminal"
  homepage "https://docs.sherpo.io"
  url "https://registry.npmjs.org/@sherpo/cli/-/cli-1.0.0.tgz"
  sha256 "9573757c109968c40009b9461e35cedd0930a549ed231fafef67772c28b206a6"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sherpo --version")
    assert_match "sherpo products list", shell_output("#{bin}/sherpo commands --output json")
  end
end
