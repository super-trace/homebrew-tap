class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27.2/stcli_2026.11.27.2_darwin_universal.tar.gz"
  sha256 "1a66801174964c5693c1c559ee6ebbac76e46b848f8898c808eb4e9fd56f7fd3"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27.2/stcli_2026.11.27.2_linux_amd64.tar.gz"
      sha256 "f776af41b2041047084de48ffac38eb8228b8c8b8499f73f59772305d691391c"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27.2/stcli_2026.11.27.2_linux_arm64.tar.gz"
      sha256 "a6494b4b3499537942e2956cfc8de27291f7516b722c8593b6cc1bd057b86655"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
