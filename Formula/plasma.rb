class Plasma < Formula
  desc "Fork of the Blood programming language"
  homepage "https://github.com/bloodhq/plasma"
  version "0.0.26-plasma.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/bloodhq/plasma/releases/download/v0.0.26-plasma.1/plasma-0.0.26-plasma.1-macos-arm64.tar.gz"
      sha256 "a1ac2aa7256d114a42736423ca4217e4031bb4a1073b54b456b4f00c7e4e76e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bloodhq/plasma/releases/download/v0.0.26-plasma.1/plasma-0.0.26-plasma.1-linux-x86_64.tar.gz"
      sha256 "2e8b58fb0ddaa9f1204c0135263fdaf27dff2c51580992cfc8f9430b88dd0199"
    end

    on_arm do
      url "https://github.com/bloodhq/plasma/releases/download/v0.0.26-plasma.1/plasma-0.0.26-plasma.1-linux-arm64.tar.gz"
      sha256 "d3532bff22d56809f6da634f5f6ab9095452ef217f434d69786ab2cb2b0f5710"
    end
  end

  # The compiler finds std-store/ and share/ next to its own file, so they stay together.
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"plasma", libexec/"plasma-dev"
  end

  def caveats
    <<~TEXT
      Building programs needs Clang 16 or newer.
      The command is plasma. It doesn't replace an installed blood.
    TEXT
  end

  test do
    assert_match "plasma #{version} ", shell_output("#{bin}/plasma --version")
    system bin/"plasma", "new", "hello"
    cd "hello" do
      system bin/"plasma", "test"
    end
  end
end
