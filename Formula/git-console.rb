class GitConsole < Formula
  desc "Follow every change on GitHub, from review to release, in your terminal"
  homepage "https://github.com/git-console/git-console#readme"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.1/git-console-aarch64-apple-darwin.tar.gz"
      sha256 "87ed505f37edc082d638f568acfb92b5d14598dac6cf6ed24b9c716838b1bafe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.1/git-console-x86_64-apple-darwin.tar.gz"
      sha256 "71d91cbc4c2649894b6eaf0a3cfa8440cd7ed29a9cb0c614dfaf55dcd97667eb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/git-console/git-console/releases/download/v0.1.1/git-console-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d1b215bef3ffd3cbce6ff2c267c0fb40632445f1dad6cdc031d5acead451507"
    end
    if Hardware::CPU.intel?
      url "https://github.com/git-console/git-console/releases/download/v0.1.1/git-console-x86_64-unknown-linux-musl.tar.gz"
      sha256 "650136199ee5e04d54dd8cfae5636783693d30a8e67a7091b502ca985a427ede"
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
