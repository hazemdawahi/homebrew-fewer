# Fewer's Homebrew formula, for the tap hazemdawahi/homebrew-fewer (its Formula/fewer.rb):
#   brew install hazemdawahi/fewer/fewer
# It installs a release's ready-made programs, fewer and fewer-pack, and changes nothing in
# Claude Code: `fewer install` does that, after showing every change and asking first (the
# caveats say so). Claude Code is then given Homebrew's link, <prefix>/bin/fewer, which a brew
# upgrade keeps; `fewer update` runs brew update (not with HOMEBREW_NO_AUTO_UPDATE set), then brew
# upgrade fewer, and `fewer uninstall` leaves the programs to brew uninstall fewer.
#
# This file is the formula with each release's values left to fill: the version, the four
# tarballs' links and their checksums. formula.sh, beside it, fills them from the release's tag
# and SHA256SUMS (and leaves the version line out for the release's own links, which name the
# version: Homebrew reads it from them), so a release's tap update is one command:
#   sh packaging/homebrew/formula.sh -o ../homebrew-fewer/Formula/fewer.rb v1.2.15
class Fewer < Formula
  desc "Claude Code with fewer tokens and the same answers; the full text stays local"
  homepage "https://github.com/hazemdawahi/fewer"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hazemdawahi/fewer/releases/download/v1.2.20/fewer-aarch64-apple-darwin.tar.gz"
      sha256 "e3ca829bec1462360ce275dd24207eacab06fb6b4dec513218b833e6b8194597"
    end
    on_intel do
      url "https://github.com/hazemdawahi/fewer/releases/download/v1.2.20/fewer-x86_64-apple-darwin.tar.gz"
      sha256 "447663da8302d0b19329a8163343f47f71e0944dbe975fc053abb305a500dea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hazemdawahi/fewer/releases/download/v1.2.20/fewer-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1056b1e1c3a70e15dea624d941f3136394430dfb0cfed4b78d6ca0b21bd9a57"
    end
    on_intel do
      url "https://github.com/hazemdawahi/fewer/releases/download/v1.2.20/fewer-x86_64-unknown-linux-musl.tar.gz"
      sha256 "796bf961e43d6f24772cd28c6fdd03dcfdcb05b1ad98dd45f1cce1d6e3b70176"
    end
  end

  # (each tarball holds the two programs at its top)
  def install
    bin.install "fewer", "fewer-pack"
  end

  # (no post_install: Claude Code's settings and switches are the person's, changed only by
  # their own fewer install)
  def caveats
    <<~EOS
      To put Fewer into Claude Code, run:
        fewer install
      It shows every change it will make in Claude Code and asks before it makes
      them; nothing changes there before your yes.
      Have Fewer from its one-line install too? Run ~/.local/bin/fewer uninstall
      first (it takes Fewer out of Claude Code; if ~/.local/bin/fewer is still
      there after it, remove it and ~/.local/bin/fewer-pack), then fewer install
      in a new terminal: one copy stays.
      Later: fewer update upgrades Fewer with Homebrew and brings Claude Code's side
      up to it. After a plain brew upgrade, run fewer install too: it brings Claude
      Code's side up to the new version. fewer uninstall takes Fewer out of Claude
      Code, and then brew uninstall fewer removes the programs.
    EOS
  end

  test do
    assert_match "fewer #{version}", shell_output("#{bin}/fewer --version")
  end
end
