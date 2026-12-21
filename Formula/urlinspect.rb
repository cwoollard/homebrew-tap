class Urlinspect < Formula
  desc "Inspect HTTP headers, Content Security Policies and TLS certificates"
  homepage "https://github.com/cwoollard/urlinspect"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cwoollard/urlinspect/releases/download/v0.2.0/urlinspect-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "03eaa7f688b90574858112763019f90d05245fdcc0a9ccb717b24e651c58399f"
    end
    on_intel do
      url "https://github.com/cwoollard/urlinspect/releases/download/v0.2.0/urlinspect-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "d691e9ca8c26db1837fbf20689ca97661062c5fd4c43f14ed7cb51c3c4cc35e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cwoollard/urlinspect/releases/download/v0.2.0/urlinspect-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb2bacf02cb9ff2bc548e266fa4cd2fed96ebacd4c69c2029a83e1c608ffdd13"
    end
  end

  def install
    bin.install "urlinspect"
  end

  test do
    assert_match "urlinspect #{version}", shell_output("#{bin}/urlinspect --version")
  end
end
