class Gtm < Formula
  desc "Goto-anything picker for the shell, tmux and nvim"
  homepage "https://github.com/mbroadhead/gtm"
  # shortcut: git ssh URL because the repo is private (works only with GitHub ssh access);
  # switch to a GoReleaser cask (as holt) once public
  url "git@github.com:mbroadhead/gtm.git", using: :git, tag: "v0.1.0", revision: "f640b274e0f0b5b875c444d18e8ed995379fe390"
  head "git@github.com:mbroadhead/gtm.git", using: :git, branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/mbroadhead/gtm/internal/cli.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/gtm"
  end

  test do
    assert_equal "gtm #{version}", shell_output("#{bin}/gtm --version").strip
  end
end
