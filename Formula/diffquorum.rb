class Diffquorum < Formula
  desc "Zero-dependency multi-agent pointer coordination, blind anti-fake-quorum & modal-safe wake CLI"
  homepage "https://github.com/Ziqi/diffquorum"
  url "https://github.com/Ziqi/diffquorum/releases/download/v0.6.0/diffquorum-v0.6.0.tar.gz"
  sha256 "5917ce3d1d05960745d62501f510d8905f4c61eff377f66d4f3e6e4082ef7f5f"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.mkpath
    system "cp", "-R", ".", libexec
    (bin/"diffquorum").write <<~EOS
      #!/bin/bash
      set -euo pipefail
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/scripts/diffquorum.py" "$@"
    EOS
    chmod 0755, bin/"diffquorum"
    bin.install_symlink "diffquorum" => "dq"
  end

  test do
    ver_out = shell_output("#{bin}/diffquorum --version")
    assert_match "0.6.0", ver_out
    system bin/"diffquorum", "--help"
    system bin/"diffquorum", "init", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "preflight", "--root", testpath/"dq-demo", "--write-path", testpath/"dq-demo"
    system bin/"diffquorum", "doctor", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "quorum", "--root", testpath/"dq-demo", "--topic", "Brew smoke test"
    system bin/"diffquorum", "peer-gate-check", "--action", "daily_coding", "--actor-seat", "worker-a"
    system bin/"diffquorum", "pipeline-check", "--stages", "s1,s2", "--from-seat", "s1", "--to-seat", "s2", "--direction", "forward", "--artifact-sha256", "a" * 64
    system bin/"diffquorum", "rogan-gladen", "--observed-passes", "80", "--total", "100", "--sensitivity", "0.95", "--specificity", "0.90"
  end
end
