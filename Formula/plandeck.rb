class Plandeck < Formula
  desc "Board and dependency graph of a project from docs/roadmap.toml"
  homepage "https://github.com/Lorenzo-Se/plandeck"
  url "https://github.com/Lorenzo-Se/plandeck/releases/download/v0.2.1/plandeck-v0.2.1-darwin-arm64.tar.gz"
  sha256 "d9ece931d6c750b80f1784187ddd22d2c8722f51458efa41d8619dcc17f62acd"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "plandeck"
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      For Claude Code, link the skill:
        ln -s #{opt_pkgshare}/skills/plandeck ~/.claude/skills/

      In a project, `plandeck init` creates docs/roadmap.toml and prints
      the paragraph for AGENTS.md.
    EOS
  end

  test do
    assert_match "plandeck next", shell_output("#{bin}/plandeck help")
    system bin/"plandeck", "init"
    assert_match "1.1", shell_output("#{bin}/plandeck next")
  end
end
