class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28.2/stcli_2026.11.28.2_darwin_universal.tar.gz"
  sha256 "4cff38ef40ab8a51b4edd9680e5ae3d194c1bd94c1deb07e753b0789369d239a"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28.2/stcli_2026.11.28.2_linux_amd64.tar.gz"
      sha256 "7bd1ec12bd06efe04ce948b0dce8d8036c0e2711d5e84a4a38e199de19445b74"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28.2/stcli_2026.11.28.2_linux_arm64.tar.gz"
      sha256 "81b0f89f4aa4bb521c1af8a7379ea4bdf91934fee5adc973afcc86a5d1278bfe"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
