class HarnessMgr < Formula
  desc "TUI and CLI to diagnose, update, and manage AI coding tools"
  homepage "https://github.com/littledog-inds/harness-mgr"
  url "https://github.com/littledog-inds/harness-mgr/releases/download/v2.18.0/harness-mgr-2.18.0-homebrew.tgz"
  sha256 "705393553c84bc808c5d5ce99ba37e96c3af92acd43293965b22d5c656ac33d3"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
    man_page = "#{libexec}/lib/node_modules/harness-mgr/man/hm.1"
    man1.install man_page if File.exist?(man_page)
  end

  test do
    assert_match "hm v#{version}", shell_output("#{bin}/hm --version")
  end
end
