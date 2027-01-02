class GitConsole < Formula
  desc "Follow every change on GitHub, from review to release, in your terminal"
  homepage "https://github.com/git-console/git-console#readme"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.2/git-console-aarch64-apple-darwin.tar.gz"
      sha256 "3c80c8dad0f11b4eae9b67865bfd9b27e5da248c8234ddf8c9216dc804b144b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.2/git-console-x86_64-apple-darwin.tar.gz"
      sha256 "a61c8b7e116be524cc3e3f44e6b39ab5b6ab07df7c4027513bb1dd858d9b4d74"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.2/git-console-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17b5623fedcca38d41775b109421723e274cf1f4f1151508176867d1558dd3be"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.2/git-console-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1dc105868d9a3d01df602b39505bd1e96e8a682364e791d8b4b18e5efb8a3050"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {
      "gic": [
        "git-console"
      ]
    },
    "aarch64-unknown-linux-gnu": {
      "gic": [
        "git-console"
      ]
    },
    "aarch64-unknown-linux-musl-dynamic": {
      "gic": [
        "git-console"
      ]
    },
    "aarch64-unknown-linux-musl-static": {
      "gic": [
        "git-console"
      ]
    },
    "x86_64-apple-darwin": {
      "gic": [
        "git-console"
      ]
    },
    "x86_64-pc-windows-gnu": {
      "gic.exe": [
        "git-console.exe"
      ]
    },
    "x86_64-unknown-linux-gnu": {
      "gic": [
        "git-console"
      ]
    },
    "x86_64-unknown-linux-musl-dynamic": {
      "gic": [
        "git-console"
      ]
    },
    "x86_64-unknown-linux-musl-static": {
      "gic": [
        "git-console"
      ]
    }
  }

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
      bin.install "gic"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gic"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gic"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gic"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    generate_completions_from_executable(bin/"gic", "completions")
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
