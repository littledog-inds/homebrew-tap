class HarnessMgr < Formula
  desc "TUI and CLI to diagnose, update, and manage AI coding tools"
  homepage "https://github.com/littledog-inds/harness-mgr"
  url "https://github.com/littledog-inds/harness-mgr/releases/download/v2.16.2/harness-mgr-2.16.2-homebrew.tgz"
  sha256 "cac64b7d27be10a739120cb69020e767ba5f5a943669c5c1bcaeff87e5c3dee7"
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
