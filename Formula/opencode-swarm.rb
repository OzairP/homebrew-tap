class OpencodeSwarm < Formula
  desc "Parallel worker coordination and native transcripts for OpenCode"
  homepage "https://github.com/OzairP/opencode-multitask"
  url "https://github.com/OzairP/opencode-multitask/releases/download/v0.9.1/opencode-multitask-0.9.1-darwin-arm64.tar.gz"
  version "0.9.1"
  sha256 "3fd15b650739a62dd440040c06f510c58a9a04e4abb33dd3a4d394d1894fd5e2"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "anomalyco/tap/opencode-v2"

  def install
    libexec.install Dir["*"]
    stock = Formula["anomalyco/tap/opencode-v2"].opt_bin/"opencode"
    %w[opencode ocm].each do |name|
      shim = libexec/"shims"/name
      shim.write <<~SH
        #!/bin/sh
        export OCM_STOCK_BINARY="#{stock}"
        export OCM_BREW_ROOT="#{opt_prefix}"
        exec "#{opt_libexec}/ocm" #{"--ocm-transparent " if name == "opencode"}"$@"
      SH
      chmod 0755, shim
    end
    bin.install_symlink libexec/"shims/ocm" => "opencode-swarm"
  end

  def caveats
    <<~EOS
      To opt in, run opencode-swarm install and put ~/.local/bin first in PATH.
      Run opencode-swarm uninstall before removing the formula.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode-swarm --version")
    assert_match "opencode v", shell_output("#{libexec}/shims/opencode --version")
  end
end
