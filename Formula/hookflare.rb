class Hookflare < Formula
  desc "Never miss a webhook. Open-source webhook infrastructure on Cloudflare Workers."
  homepage "https://github.com/hookedge/hookflare"
  url "https://registry.npmjs.org/hookflare/-/hookflare-0.0.5.tgz"
  sha256 "05b82c4eb48e0321e2fb26c32f5aea130b10403da9a990639c137268069abcd5"
  license "Apache-2.0"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/hookflare"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hookflare --version")
    assert_match "ok", shell_output("#{bin}/hookflare health --json 2>&1 || true")
  end
end
