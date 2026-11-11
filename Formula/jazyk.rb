# frozen_string_literal: true

class Jazyk < Formula
  desc "Natural language compiler with a persistent semantic graph"
  homepage "https://jazyk.org"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.0/jazyk-aarch64-apple-darwin.tar.gz"
      sha256 "c98267de72c1bc23ba477c5627e06bf2510b7624d017664d598e060dd2709321"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.0/jazyk-x86_64-apple-darwin.tar.gz"
      sha256 "c91b9c1104f0acca73d5bac5b2cef096c9663e561c9fdf31ac234d68e5e27189"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.0/jazyk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "972537a87449b571a688e2a005667ed6829c45e2d5c1eb4cdb2248701e153037"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.0/jazyk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36274aecb999035fe40c01772a6e38cd56cf0e53b5bd635de489a5bc24f14e66"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"jazyk"
  end

  test do
    assert_match "usage: jazyk", shell_output("#{bin}/jazyk --help")
    assert_predicate libexec/"lib", :directory?
  end
end
