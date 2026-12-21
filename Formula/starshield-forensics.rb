class StarshieldForensics < Formula
  desc "Offline Chromium LevelDB carver, PDF/container tamper screener, and 11-tool MCP CLI"
  homepage "https://ziqi.github.io/starshield/"
  url "https://files.pythonhosted.org/packages/b7/a0/f1267ba8c62e1ee46ec28b7a6652ef14b5594f26cdd4c63e35d629120b9a/starshield_forensics-0.6.0.tar.gz"
  sha256 "1989a93b560eebdedd122e9a5e374938154b848160b93f119df2b0171a872018"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "starshield", "LICENSE"
    (bin/"starshield").write <<~EOS
      #!/bin/bash
      set -euo pipefail
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -P -s -m starshield.cli "$@"
    EOS
    chmod 0755, bin/"starshield"
  end

  test do
    output = shell_output("#{bin}/starshield demo")
    assert_match "starshield-forensics/0.6.0", output
    mcp_out = pipe_output("#{bin}/starshield mcp", '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' + "\n")
    assert_match "starshield_demo", mcp_out
    assert_match "starshield_inspect_pdf_tamper", mcp_out
    assert_match "starshield_ingest_velo_zip", mcp_out

    (testpath/"starshield").mkpath
    (testpath/"starshield/__init__.py").write "raise RuntimeError('SHADOW_HIJACK')\n"
    (testpath/"starshield/cli.py").write "raise RuntimeError('SHADOW_HIJACK')\n"

    py = Formula["python@3.12"].opt_bin/"python3.12"
    userbase = testpath/"userbase"
    begin
      ENV["PYTHONUSERBASE"] = userbase.to_s
      usersite = Pathname.new(shell_output("#{py} -c 'import site; print(site.getusersitepackages())'").strip)
      ENV["PYTHONUSERSITE"] = usersite.to_s
      (usersite/"starshield").mkpath
      (usersite/"starshield/__init__.py").write "raise RuntimeError('USERSITE_HIJACK')\n"
      (usersite/"inject.pth").write "import os; os._exit(99)\n"

      safe_out = Dir.chdir(testpath) { shell_output("#{bin}/starshield demo") }
      assert_match "starshield-forensics/0.6.0", safe_out
    ensure
      ENV.delete("PYTHONUSERBASE")
      ENV.delete("PYTHONUSERSITE")
    end
  end
end
