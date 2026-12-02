class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.02/stcli_2026.12.02_darwin_universal.tar.gz"
  sha256 "90f76158de0f8bffbe16479fa45af1c0d91f3257482fdd2a8c5ba69ea52e6110"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.02/stcli_2026.12.02_linux_amd64.tar.gz"
      sha256 "7860c8a6e947e6e8da1b97b7295002170461decea250195cefc633d5f3189dea"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.02/stcli_2026.12.02_linux_arm64.tar.gz"
      sha256 "b3e0dfde640422d536aff538659db5e4879ffe3d80bc2266970b4cd1f120471e"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
