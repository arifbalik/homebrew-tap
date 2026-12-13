class Dtective < Formula
  desc "Zephyr devicetree explorer, checks and language server"
  homepage "https://github.com/arifbalik/dtective"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arifbalik/dtective/releases/download/v0.1.0/dtective-aarch64-macos"
      sha256 "ced66445587370df13b32a9a02fd93d88c50a57669a9248c73db1e6582e97a0e"
    end
    on_intel do
      url "https://github.com/arifbalik/dtective/releases/download/v0.1.0/dtective-x86_64-macos"
      sha256 "d74710e9c32c6d0cad0e6f5eb9820a9ef0aa83438223201076a853359bf28473"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/arifbalik/dtective/releases/download/v0.1.0/dtective-aarch64-linux"
      sha256 "82eb4423b3a990d2cced7c8946cfb8ffcbd04261c885ea231fe5b4c561fe1dd1"
    end
    on_intel do
      url "https://github.com/arifbalik/dtective/releases/download/v0.1.0/dtective-x86_64-linux"
      sha256 "51df3bcfb760422200df62a355b5d5062a16f6cf6cf584ecac21dfa49946e51d"
    end
  end

  def install
    bin.install Dir["dtective-*"].first => "dtective"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dtective help")
  end
end
