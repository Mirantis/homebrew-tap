class MkectlAT423 < Formula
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
    root_url "https://github.com/Mirantis/homebrew-tap/releases/download/mkectl-4.2.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8662a627d40675b9a8de44865cedfa366ead5eaa0955404e6caffce1ce1c06e9"
    sha256 cellar: :any_skip_relocation, sequoia:       "2ea56d77a89e136ededb80e98426c6e50c1e6189834a8ee40b579d0d939b961d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9869ac7ee80f446fabbac3588389c15c859b18d87bec42100295b027ce91488d"
  end

  def install
    bin.install "mkectl"
  end

  test do
    assert_match "Version: v#{VERSION}", shell_output("#{bin}/mkectl version")
  end
end
