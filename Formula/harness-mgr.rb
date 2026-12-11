class HarnessMgr < Formula
  desc "TUI and CLI to diagnose, update, and manage AI coding tools"
  homepage "https://github.com/littledog-inds/harness-mgr"
  url "https://github.com/littledog-inds/harness-mgr/releases/download/v2.12.0/harness-mgr-2.12.0.tgz"
  sha256 "62e597e5ab3d953f9fad7f33a352542e0a6080b856dbbc3b7e6856de04ab1495"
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