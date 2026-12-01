# frozen_string_literal: true

class Jazyk < Formula
  desc "Natural language compiler with a persistent semantic graph"
  homepage "https://jazyk.org"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.3/jazyk-aarch64-apple-darwin.tar.gz"
      sha256 "6a702421064b8da4f834ab75c3e65e1edcf1fd61df5e2c58ba0e38d5553be916"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.3/jazyk-x86_64-apple-darwin.tar.gz"
      sha256 "442b8701fd93f255d153335ae8e6efb8b19844a7af06f770fefe8e06e0707347"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.3/jazyk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f347ce5d76f602063286796bf420aa12f6fb710212e6acb9cd55dc92be10d302"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.3/jazyk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad9bf35fc99baa6b7ecb2e56cdbfde6f1feb7d23b7d5aa8cbf0a6e86e663a941"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"jazyk"
  end

  test do
    assert_match "usage: jazyk", shell_output("#{bin}/jazyk --help")
    assert_predicate libexec/"lib", :directory?
    refute_predicate bin/"jazyk", :symlink?
    assert_match libexec.to_s, (bin/"jazyk").read
  end
end
