class Porthole < Formula
  desc "Watch a single macOS window live in a terminal"
  homepage "https://github.com/jordanmessina/porthole"
  url "https://github.com/jordanmessina/porthole/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "8c44fabf0f36667c1eaa8752e8e8455c1978e6694240e76a8135489c512b4ea9"
  license "Apache-2.0"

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
    assert_match "expects mov or mp4", shell_output("#{bin}/porthole watch --record-format invalid 2>&1", 2)
    assert_path_exists pkgshare/"skills/porthole/SKILL.md"
  end
end
