class UrlInspect < Formula
  desc "Inspect HTTP headers, Content Security Policies and TLS certificates"
  homepage "https://github.com/cwoollard/url-inspect"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.3/url-inspect-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "aa9d6c42a7267af6a33efd99c3abad6ce3ea52646331b5b373cf57aab860b9a4"
    end
    on_intel do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.3/url-inspect-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "5b1daba0c6e35280ce80979a56b971708250aef323ff6796c5864c686305c528"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cwoollard/url-inspect/releases/download/v0.1.3/url-inspect-v0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8359b2e2391c181deda0b3d38da6cd04ccf4606b4d080fbc2ba5f8be986e64bf"
    end
  end

  def install
    bin.install "url-inspect"
  end

  test do
    assert_match "url-inspect #{version}", shell_output("#{bin}/url-inspect --version")
  end
end
