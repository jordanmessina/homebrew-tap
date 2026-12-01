class Porthole < Formula
  desc "Watch a single macOS window live in a terminal"
  homepage "https://github.com/jordanmessina/porthole"
  url "https://github.com/jordanmessina/porthole/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "bb0a98e578d90ef9f890fa866f70d53f009a1e2bf8dcc48cf27f5bf297503ee7"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/jordanmessina/porthole/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "dca8134dc00df16090e1d599e862327c7011d7b1256e943cd80bbe48e0aaef6c"
    sha256 cellar: :any_skip_relocation, sequoia:       "4430d02601daef81d96bf2f18b86961f638fb986d324d87eea8ef4a349e063b2"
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
    assert_match "expects mov or mp4", shell_output("#{bin}/porthole watch --record-format invalid 2>&1", 2)
    assert_path_exists pkgshare/"skills/porthole/SKILL.md"
  end
end
