class Localazy < Formula
  desc "CLI tool for the Localazy platform"
  homepage "https://localazy.com"

  if Hardware::CPU.arm?
    url "https://dist.localazy.com/macosArm64/macos-v2.0.13.tar.gz"
    sha256 "3231b2730eae75c30ecf5bdb423e6a679b6a1b1923d01c001f5fdcde1246da3a"
  elsif Hardware::CPU.intel?
    url "https://dist.localazy.com/macos/macos-v2.0.13.tar.gz"
    sha256 "d1abebe1ad0d0828978c447473d63481318c8d8faa121f5832ff5c8ceb8963a3"
  end

  depends_on "curl"

  def install
    bin.install "localazy"
  end

  test do
    system "#{bin}/localazy", "-h"
  end
end
