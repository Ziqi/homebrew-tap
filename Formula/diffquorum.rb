class Diffquorum < Formula
  desc "Zero-dependency multi-agent pointer coordination, blind anti-fake-quorum & modal-safe wake CLI"
  homepage "https://github.com/Ziqi/diffquorum"
  url "https://github.com/Ziqi/diffquorum/releases/download/v0.5.0/diffquorum-v0.5.0.tar.gz"
  sha256 "4d48f265e0a46e5f7d54acc598e18cdb7d8e6210ab28fcf18a63bcbeccfc7ba9"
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
    assert_match "0.5.0", ver_out
    system bin/"diffquorum", "init", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "preflight", "--root", testpath/"dq-demo", "--write-path", testpath/"dq-demo"
    system bin/"diffquorum", "doctor", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "quorum", "--root", testpath/"dq-demo", "--topic", "Brew smoke test"
    system bin/"diffquorum", "peer-gate-check", "--action", "daily_coding", "--actor-seat", "worker-a"
    system bin/"diffquorum", "pipeline-check", "--stages", "s1,s2", "--from-seat", "s1", "--to-seat", "s2", "--direction", "forward", "--artifact-sha256", "a" * 64
  end
end
