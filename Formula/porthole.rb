class Porthole < Formula
  desc "Watch a single macOS window live in a terminal"
  homepage "https://github.com/jordanmessina/porthole"
  url "https://github.com/jordanmessina/porthole/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "bb0a98e578d90ef9f890fa866f70d53f009a1e2bf8dcc48cf27f5bf297503ee7"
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
