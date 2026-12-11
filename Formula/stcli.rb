class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.11/stcli_2026.12.11_darwin_universal.tar.gz"
  sha256 "36d10db99b63bf6a3a9060e1c53f41821128b951cc2114f9f2b3763beb688996"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.11/stcli_2026.12.11_linux_amd64.tar.gz"
      sha256 "f37651ec6e8e0362a7f8fa1d19698166ed326bb2bc835d2ea212e250f2e48247"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.11/stcli_2026.12.11_linux_arm64.tar.gz"
      sha256 "999f8f867ebf343d5eed1ad788eb28cb5d9aae9999a339be6cd88439529c6639"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
