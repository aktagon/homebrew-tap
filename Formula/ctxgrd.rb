class Ctxgrd < Formula
  desc "Lint your context: ADR, PRD, SPEC, HANDOFF and README structure"
  homepage "https://github.com/aktagon/ctxgrd"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aktagon/ctxgrd/releases/download/v6.6.0/ctxgrd-v6.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b1d1bdfec7e260e0f20f8fc976350fe1fa22164c1e298563f28820988d0bfa5"
    end
    on_intel do
      url "https://github.com/aktagon/ctxgrd/releases/download/v6.6.0/ctxgrd-v6.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "a712c9f2403b0b2ca093717327de841c0085bf346f27163917bd57248c2c0a3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aktagon/ctxgrd/releases/download/v6.6.0/ctxgrd-v6.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54cc067cae9a5027783784ec2eabe6b79b8a12ba1a5a588e63f3f33b4f01022a"
    end
  end

  def install
    bin.install "ctxgrd"
  end

  test do
    assert_match "ctxgrd #{version}", shell_output("#{bin}/ctxgrd --version")
  end
end
