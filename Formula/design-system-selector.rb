class DesignSystemSelector < Formula
  desc "CLI tool that recommends design systems based on your project needs"
  homepage "https://github.com/TheLostByGass/design-system-selector"
  url "https://registry.npmjs.org/design-system-selector/-/design-system-selector-1.0.0.tgz"
  sha256 "PLACEHOLDER"
  license "MIT"

  depends_on "node@20"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/design-system-selector"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/design-system-selector --version")
  end
end
