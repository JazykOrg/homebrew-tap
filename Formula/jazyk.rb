# frozen_string_literal: true

class Jazyk < Formula
  desc "Natural language compiler with a persistent semantic graph"
  homepage "https://jazyk.org"
  version "0.2.2"
  license "MIT"
  revision 1

  on_macos do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.2/jazyk-aarch64-apple-darwin.tar.gz"
      sha256 "051dd51a06365057df4228549f1101c8853bd6e063dc42f9e9a28e0d1081e278"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.2/jazyk-x86_64-apple-darwin.tar.gz"
      sha256 "2c0acd54e1db1f0d2ede2ebcf0b770aea8bae2c28587a2cff933030db2159216"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.2/jazyk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "479c459360447e0146f216825f1b92f5e95ff11994ab36b4b73644a966a19ed6"
    end
    on_intel do
      url "https://github.com/JazykOrg/Jazyk/releases/download/v0.2.2/jazyk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c6a9111e737ee2e6a611aa2322bb43da9118ca6c03fd33ef3ae1020e1ad9c05"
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
