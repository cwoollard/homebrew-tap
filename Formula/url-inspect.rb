class UrlInspect < Formula
  desc "Inspect HTTP headers, Content Security Policies and TLS certificates"
  homepage "https://github.com/cwoollard/url-inspect"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.2/url-inspect-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b2330ba71bcef2d839d86cc4c4530a858b73c750dc0751050de8fa3320f23708"
    end
    on_intel do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.2/url-inspect-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "8b79966272eb4942815e52e891a5f09ddf7b28d4f92eb3d891f9bc7fceb6c328"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.2/url-inspect-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "109ea9bdd405cc2b14f2aad0ce0b77ed7ca7da297267c39cc4fee7ff542cb121"
    end
  end

  def install
    bin.install "url-inspect"
  end

  test do
    assert_match "url-inspect #{version}", shell_output("#{bin}/url-inspect --version")
  end
end
