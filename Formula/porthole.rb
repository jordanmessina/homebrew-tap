class Porthole < Formula
  desc "Watch a single macOS window live in a terminal"
  homepage "https://github.com/jordanmessina/porthole"
  url "https://github.com/jordanmessina/porthole/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c4a177e65414b38069b9fe27111bae2ad18feb42491be781e64920404b0b2e9a"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/jordanmessina/porthole/releases/download/v0.1.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b21f9e2cbb09e4db5d06a145c65f36153005d11ddf38af4935db25d72d743423"
    sha256 cellar: :any_skip_relocation, sequoia:       "bb60552d584e1a05000d8b004b77bac04360775f642bbd43e53700309aab8306"
  end

  depends_on macos: :sonoma
  uses_from_macos "swift" => :build

  deny_network_access!

  def install
    system "swift", "build", *std_swift_args
    bin.install ".build/release/porthole"
    (pkgshare/"skills").install "skills/porthole"
  end

  test do
    assert_equal "porthole #{version}", shell_output("#{bin}/porthole --version").strip
    assert_match(/fps/i, shell_output("#{bin}/porthole watch --fps 0 2>&1", 2))
    assert_path_exists pkgshare/"skills/porthole/SKILL.md"
  end
end
