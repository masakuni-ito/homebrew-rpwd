class Rpwd < Formula
  desc "A Rust-based pwd alternative with advanced display options."
  homepage "https://github.com/masakuni-ito/rpwd"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.2.1/rpwd-aarch64-apple-darwin.tar.xz"
      sha256 "cf021314e226393c1e951a1161946aa4e14c73779cfbe5e32f09e954a0f9f551"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.2.1/rpwd-x86_64-apple-darwin.tar.xz"
      sha256 "b123b4941f08891a2c1e30fe3aca55080b7e12dcf9d1dc52fa93466470c16074"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.2.1/rpwd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8f82291a8b6e2a31e063d901c313a677f8f19902fa12626c2494d5e2776dd5e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.2.1/rpwd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a798f0bdaf7efe8bb04eed2ad99273de1631bdfe942300fb18ea622d20a9a35"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "rpwd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rpwd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rpwd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rpwd"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
