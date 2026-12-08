class Wrkgrd < Formula
  desc "Verify code: runs a project's build and tests and reports only failures"
  homepage "https://github.com/aktagon/wrkgrd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.10.0/wrkgrd-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "8687121d00118099a7a7fcee79b6898051bb0265acd88ac363d395a281d27009"
    end
    on_intel do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.10.0/wrkgrd-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "9e419ffc7f8a853ed3584eea2ac40046136e7be145c0d0ccbabdab430dadef43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.10.0/wrkgrd-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e5da75c7e2d334e107c3709960989b3a150f03116d546c99d1db4199f6ad8fa"
    end
  end

  def install
    bin.install "wrkgrd"
  end

  test do
    assert_match "wrkgrd #{version}", shell_output("#{bin}/wrkgrd --version")
  end
end
