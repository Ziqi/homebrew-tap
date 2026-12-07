class Starcouncil < Formula
  desc "Compatibility alias for DiffQuorum (pointer blackboard, blind quorum & 6-gate wakeup CLI)"
  homepage "https://github.com/Ziqi/diffquorum"
  url "https://github.com/Ziqi/diffquorum/releases/download/v0.6.0/diffquorum-v0.6.0.tar.gz"
  sha256 "5917ce3d1d05960745d62501f510d8905f4c61eff377f66d4f3e6e4082ef7f5f"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.mkpath
    system "cp", "-R", ".", libexec
    (bin/"starcouncil").write <<~EOS
      #!/bin/bash
      set -euo pipefail
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/scripts/starcouncil.py" "$@"
    EOS
    chmod 0755, bin/"starcouncil"
  end

  test do
    ver_out = shell_output("#{bin}/starcouncil --version")
    assert_match "0.6.0", ver_out
    system bin/"starcouncil", "init", "--root", testpath/"sc-demo"
    system bin/"starcouncil", "doctor", "--root", testpath/"sc-demo"
    system bin/"starcouncil", "council", "--root", testpath/"sc-demo", "--topic", "Brew compat test"
  end
end
