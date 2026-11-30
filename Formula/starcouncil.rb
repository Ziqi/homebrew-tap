class Starcouncil < Formula
  desc "Compatibility alias for DiffQuorum (pointer blackboard, blind quorum & 6-gate wakeup CLI)"
  homepage "https://github.com/Ziqi/diffquorum"
  url "https://github.com/Ziqi/diffquorum/releases/download/v0.4.0/diffquorum-v0.4.0.tar.gz"
  sha256 "09d21eae1797f3e2049d33b08e3a870dca253c3d9599d3fb152efd179bfef283"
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
    assert_match "0.4.0", ver_out
    system bin/"starcouncil", "init", "--root", testpath/"sc-demo"
    system bin/"starcouncil", "doctor", "--root", testpath/"sc-demo"
    system bin/"starcouncil", "council", "--root", testpath/"sc-demo", "--topic", "Brew compat test"
  end
end
