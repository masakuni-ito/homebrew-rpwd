class Rpwd < Formula
  desc "A Rust-based pwd alternative with advanced display options."
  homepage "https://github.com/masakuni-ito/rpwd"
  version "0.1.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.1.6/rpwd-aarch64-apple-darwin.tar.xz"
      sha256 "c268ac0da296e6aa912c70b568c6ba4281dce07f060a9bbd2e8edade8675a546"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.1.6/rpwd-x86_64-apple-darwin.tar.xz"
      sha256 "d10967b0c081637dce1caaf767bd914a51be31c3a9e676e8be04ed3fcb778223"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.1.6/rpwd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6949e675dc35b866bc4611bf408220316c8ee4e74a8b3ab7a45b8c72f4b3a238"
    end
    if Hardware::CPU.intel?
      url "https://github.com/masakuni-ito/rpwd/releases/download/v0.1.6/rpwd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ddcf9aa57c9460ed9298674fa7a23d235c89c7532b46731aad75b71dbe0784f6"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
    bin.install "rpwd" if OS.mac? && Hardware::CPU.arm?
    bin.install "rpwd" if OS.mac? && Hardware::CPU.intel?
    bin.install "rpwd" if OS.linux? && Hardware::CPU.arm?
    bin.install "rpwd" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
