class GitConsole < Formula
  desc "Follow every change on GitHub, from review to release, in your terminal"
  homepage "https://github.com/git-console/git-console#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.0/git-console-aarch64-apple-darwin.tar.gz"
      sha256 "d24a689128e88ce837d56576fd5f8879dbc0c4c032f261adee01e27b1dfcfa04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.0/git-console-x86_64-apple-darwin.tar.gz"
      sha256 "4396bfbe2228ce1cab43f61d42558e3a5f7e6d3ea337928b17e79a78380f56da"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.0/git-console-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c45d91858273e278eed7b494d9be8d389389c31635854c7e97cfe2103fa8fba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.0/git-console-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac9ae3339a19784042e8a3bf8d47976a8f6ecbd0820523d8cd6ffcc15d2855ac"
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
