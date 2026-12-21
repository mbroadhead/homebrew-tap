class GotoAnything < Formula
  desc "Sublime-style goto-anything picker on fzf for zsh, tmux and nvim"
  homepage "https://github.com/mbroadhead/goto-anything"
  # shortcut: ssh URL because the repo is private (works only with GitHub ssh access);
  # switch to a release tarball + sha256 once public
  url "git@github.com:mbroadhead/goto-anything.git", using: :git, tag: "v0.2.0", revision: "635a5c85a7d2c23c5c273b2b2fe8ab9946ffbb3f"

  depends_on "fd"
  depends_on "fzf"
  depends_on "ripgrep"
  uses_from_macos "zsh"

  def install
    bin.install "bin/goto-anything"
    pkgshare.install "shell", "tmux", "lua"
  end

  def caveats
    <<~EOS
      Enable the front ends you want:
        zsh  (~/.zshrc):      source #{opt_pkgshare}/shell/goto-anything.zsh
        tmux (~/.tmux.conf):  source-file #{opt_pkgshare}/tmux/goto-anything.tmux
        nvim (lazy.nvim):     { dir = "#{opt_pkgshare}", config = function() require("goto-anything").setup() end }
      Recommended: bat (previews), zoxide (recent dirs), ghq (">" repos).
    EOS
  end

  test do
    assert_equal "hi", pipe_output("GA_COPY=cat #{bin}/goto-anything --copy", "hi")
  end
end
