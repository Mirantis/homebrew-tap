class Mkectl < Formula
  desc "Tool for creating and managing MKE 4.x kubernetes clusters"
  homepage "https://docs.mirantis.com/mke4k/latest/"
  VERSION = "4.2.3".freeze

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/MirantisContainers/mke-release/releases/download/v#{VERSION}/mkectl_darwin_x86_64.tar.gz"
    sha256 "240be949abe6adbac98f9e3ba15e9f82a42c17b22675e3a1f32762e3c59f2df0"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/MirantisContainers/mke-release/releases/download/v#{VERSION}/mkectl_darwin_arm64.tar.gz"
    sha256 "b28d1be6d44d8fb8f187c7223e11bf80cc168e282134700944fdff6ac18a9965"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/MirantisContainers/mke-release/releases/download/v#{VERSION}/mkectl_linux_x86_64.tar.gz"
    sha256 "b02e09edca809dd563b5cd25bfeb479d080c06111c07637cc75853709003a0d0"
  else
    odie "Unsupported platform"
  end

  bottle do
    root_url "https://github.com/Mirantis/homebrew-tap/releases/download/mkectl-4.2.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "90a3e790e73350f600f1bf55ef0124282b4c0a0f23885d6723c8524ccd570588"
    sha256 cellar: :any_skip_relocation, sequoia:       "b1786048bbb1bf4168cc7cd8e63b827a73f4b2b5994fe6c8f23712a6105960e7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0a87e64413a5d50c846d915843b36d728f1f22c64ec20c1fc9ddaef4669cae55"
  end

  def install
    bin.install "mkectl"
  end

  test do
    assert_match "Version: v#{VERSION}", shell_output("#{bin}/mkectl version")
  end
end
