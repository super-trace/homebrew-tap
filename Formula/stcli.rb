class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.03/stcli_2026.12.03_darwin_universal.tar.gz"
  sha256 "5e92684189542d9f24f719ea6904c9a26f82643af343c12f467470603955559e"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.03/stcli_2026.12.03_linux_amd64.tar.gz"
      sha256 "a9d57c5548fc9287e0f45a4ff991a91196141857392e86481de3516c88917b5c"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.12.03/stcli_2026.12.03_linux_arm64.tar.gz"
      sha256 "d5a7f48463f25f98490ed94ed50d339fbabbed4b27e66fe8809a83e210bc7010"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
