class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28/stcli_2026.11.28_darwin_universal.tar.gz"
  sha256 "bf40630140456e9b16a1c0d30d59c9b1b57d8bafa421b48cd0c62f9bc67bec96"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28/stcli_2026.11.28_linux_amd64.tar.gz"
      sha256 "ffe083f4f47767d2500b90a8fea3540f6af5b90019dcb969876389e0ac5da812"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.28/stcli_2026.11.28_linux_arm64.tar.gz"
      sha256 "ee760c482570da2cee7be325d23e9687e176aba2c2e19fb355d3c06e365f0b0a"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
