class PikoCli < Formula
  desc "CLI and MCP server for Piko, the local-first AI spreadsheet-database"
  homepage "https://github.com/woodti/piko"
  url "https://github.com/woodti/piko.git",
      tag:      "v0.3.0",
      revision: "e122d083f5019431665f6fe2a4888acf999b030d"
  license "MIT"
  head "https://github.com/woodti/piko.git", branch: "main"

  depends_on xcode: ["15.3", :build]
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "piko-cli"
    bin.install ".build/release/piko-cli" => "piko"
  end

  def caveats
    <<~EOS
      `piko` uses the same data as the Piko app (~/Library/Application Support/Piko).
      Without the app, set PIKO_BASE_URL, PIKO_API_KEY and PIKO_MODEL to run AI fields.

      Connect an agent with:
        claude mcp add piko -- piko mcp

      If you also install the Piko app with `brew install --cask woodti/tap/piko`,
      it ships its own `piko`; keep only one of the two.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/piko --version")
    output = shell_output("#{bin}/piko spaces --data-dir #{testpath} --compact")
    assert_match "[", output
  end
end
