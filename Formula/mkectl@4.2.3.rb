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
    root_url "https://github.com/Mirantis/homebrew-tap/releases/download/mkectl@4.2.3-4.2.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "dcd1a7312ab980b513c42e68a018f2339213076fec84d22aa97b8aec845a3872"
    sha256 cellar: :any_skip_relocation, sequoia:       "5f62155f2b1c4cf3c767bb4a56423e9ed57ffd2b166b636cf1c0651918f76761"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b53ad1c715ec6eb5822aa7279531668d9453aa0460d1537eb90001a9303d7721"
  end

  def install
    bin.install "mkectl"
  end

  test do
    assert_match "Version: v#{VERSION}", shell_output("#{bin}/mkectl version")
  end
end
