class Wrkgrd < Formula
  desc "Verify code: runs a project's build and tests and reports only failures"
  homepage "https://github.com/aktagon/wrkgrd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.9.0/wrkgrd-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "db048018a900c438495a390e7205b0f2fe2c39299837cfc6892353fedecfc57a"
    end
    on_intel do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.9.0/wrkgrd-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "a7cf547bdc2524983e51e1aa5a53f2a27e71ff22ab7a43a32e98825962185a21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aktagon/wrkgrd/releases/download/v0.9.0/wrkgrd-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "755024b5fdf05c449f23fe9ccaef5f604b26b2d7dd7d5bc97591d0300f5266fe"
    end
  end

  def install
    bin.install "wrkgrd"
  end

  test do
    assert_match "wrkgrd #{version}", shell_output("#{bin}/wrkgrd --version")
  end
end
