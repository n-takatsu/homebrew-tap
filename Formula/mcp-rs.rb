# Homebrew formula for mcp-rs (#578). The tap n-takatsu/homebrew-tap has a
# copy of this file (Formula/mcp-rs.rb), which its workflow updates for each
# release. It installs the prebuilt binary from the GitHub release. The
# version comes from the URL.
class McpRs < Formula
  desc "MCP server for WordPress, databases and external MCP plugins"
  homepage "https://n-takatsu.github.io/mcp-rs/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # The release has a macOS build for Apple Silicon only
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/n-takatsu/mcp-rs/releases/download/v0.32.0/mcp-rs-v0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "17304cb7610432191373291c264d0723cd56e1ad7c9006c0530336b4eef29622"
    end
  end

  on_linux do
    # The release has a Linux build for x86_64 only
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/n-takatsu/mcp-rs/releases/download/v0.32.0/mcp-rs-v0.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a06278be90e560cb23b42b103f839da90cfdf7a4adb098df6189d630be4534a"
    end
  end

  def install
    # README・LICENSEは、Homebrewが自動で入れる
    bin.install "mcp-rs"
  end

  def caveats
    <<~EOS
      Set up mcp-rs (WordPress credentials, config file, and registering it
      with Claude Desktop, Claude Code and GitHub Copilot) with:
        mcp-rs init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-rs --version")
  end
end
