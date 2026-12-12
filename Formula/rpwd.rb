class Rpwd < Formula
  desc "A Rust-based pwd alternative with advanced display options."
  homepage "https://github.com/masakuni-ito/rpwd"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.3.0/rpwd-aarch64-apple-darwin.tar.xz"
      sha256 "b48f712633c2d415197c7edef054ff07bc6d494419a03f02a8f3d0b847dd5eba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.3.0/rpwd-x86_64-apple-darwin.tar.xz"
      sha256 "13c1f037eb38733904ca11b60e766241dca038c6253f5b94fe9b3bdca158fe99"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.3.0/rpwd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b0b3f82e8bbee687ae18747259822e7bf8268eb4d424c66e42aeeb6bc979715f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.3.0/rpwd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e8592627c176596cf22d034b30657a82b5c77d56afb1dbb6088d74e64dea3a26"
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
