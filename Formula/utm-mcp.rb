class UtmMcp < Formula
  desc "MCP server that lets AI apps run and control UTM virtual machines"
  homepage "https://github.com/RossNicholson/utm-mcp"
  url "https://github.com/RossNicholson/utm-mcp/releases/download/v1.1.0/utm-mcp-1.1.0.zip"
  sha256 "599ca43d2b79a556520c97aeeb73a0e9c2b554fc16216b5c16a8fb1acd9b843e"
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
