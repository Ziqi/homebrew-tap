class Diffquorum < Formula
  desc "Zero-dependency multi-agent pointer coordination, blind anti-fake-quorum & modal-safe wake CLI"
  homepage "https://github.com/Ziqi/diffquorum"
  url "https://github.com/Ziqi/diffquorum/releases/download/v0.3.0/diffquorum-v0.3.0.tar.gz"
  sha256 "e7071996729336ca95847855ade7e40a036299748da14fa937bb12206a4f330f"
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
    assert_match "0.3.0", ver_out
    system bin/"diffquorum", "init", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "preflight", "--root", testpath/"dq-demo", "--write-path", testpath/"dq-demo"
    system bin/"diffquorum", "doctor", "--root", testpath/"dq-demo"
    system bin/"diffquorum", "quorum", "--root", testpath/"dq-demo", "--topic", "Brew smoke test"
    system bin/"diffquorum", "peer-gate-check", "--action", "daily_coding", "--actor-seat", "worker-a"
  end
end
