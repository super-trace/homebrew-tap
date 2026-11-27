class Stcli < Formula
  desc "Operate network equipment in plain English over your own SSH session"
  homepage "https://github.com/super-trace/stcli-releases"
  url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27/stcli_2026.11.27_darwin_universal.tar.gz"
  sha256 "11ca598bebe8423cd208be11d634982f5df558c5cf45d4e617fa74552520c32e"

  on_linux do
    on_intel do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27/stcli_2026.11.27_linux_amd64.tar.gz"
      sha256 "017591bab30032ba7125e4f4e3487351ed10f84baaeccf035320bbe37236ba87"
    end
    on_arm do
      url "https://github.com/super-trace/stcli-releases/releases/download/v2026.11.27/stcli_2026.11.27_linux_arm64.tar.gz"
      sha256 "b678d044c7bc0c1f9189f474712a5223598607ebf0d06d19ed6f5ccdde3c7e25"
    end
  end

  def install
    bin.install "stcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stcli version")
  end
end
