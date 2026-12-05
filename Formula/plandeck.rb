class Plandeck < Formula
  desc "Board and dependency graph of a project from docs/roadmap.toml"
  homepage "https://github.com/Lorenzo-Se/plandeck"
  url "https://github.com/Lorenzo-Se/plandeck/releases/download/v0.4.0/plandeck-v0.4.0-darwin-arm64.tar.gz"
  sha256 "20f94f90b389f41b9d70522f9d6e3409eb6271a28baf89c47daf24b1f66787b3"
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
