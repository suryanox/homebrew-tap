class Rip < Formula
  desc "A TUI to list processes bound to ports and kill them interactively"
  homepage "https://github.com/suryanox/rip"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/suryanox/rip/releases/download/v#{version}/rip-x86_64-apple-darwin.tar.gz"
      # sha256 "77f46bc6dad5d47fe87431def8077b36f446328a050e144a69b14b6d6daae19c"
    end

    on_arm do
      url "https://github.com/suryanox/rip/releases/download/v#{version}/rip-aarch64-apple-darwin.tar.gz"
      # sha256 "37ea83b2c2ced10d362d3aee233d73cb19f01521efb31528ba2a6acf5494f263"
    end
  end

  def install
    bin.install "rip"
  end

  test do
    assert_match "rip", shell_output("#{bin}/rip --help 2>&1", 1)
  end
end
