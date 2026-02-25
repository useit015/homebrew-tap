class Whichmodel < Formula
  desc "Tell me what you want to build. I'll tell you which AI model to use."
  homepage "https://github.com/useit015/whichmodel#readme"
  url "https://registry.npmjs.org/whichmodel/-/whichmodel-1.0.0.tgz"
  sha256 "3f1d39efed3035ec1a4c2bc35552b4305c2c86e6d8cd3118ff6b6da381696862"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/whichmodel"
  end

  test do
    output = shell_output("#{bin}/whichmodel --version")
    assert_match version.to_s, output
  end
end
