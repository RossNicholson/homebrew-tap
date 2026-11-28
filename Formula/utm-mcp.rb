class UtmMcp < Formula
  desc "MCP server that lets AI apps run and control UTM virtual machines"
  homepage "https://github.com/RossNicholson/utm-mcp"
  url "https://github.com/RossNicholson/utm-mcp/releases/download/v1.0.1/utm-mcp-1.0.1.zip"
  sha256 "4bfcd700f9ddce828794dc046c67e66c887c0ffc6950b3ee5e5f1aa4e0cc9b23"
  license "MIT"

  depends_on macos: :sonoma

  def install
    # A signed, notarised universal binary from the release.
    bin.install "utm-mcp"
  end

  def caveats
    <<~EOS
      utm-mcp drives UTM 5.0.9 or later (brew install --cask utm).
      Add it to Claude Code with:
        claude mcp add --scope user utm -- #{opt_bin}/utm-mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/utm-mcp --version")
  end
end
