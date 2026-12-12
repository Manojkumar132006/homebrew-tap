class Lattice < Formula
  desc "AI-native, Git-compatible Super VCS (lt CLI)"
  homepage "https://github.com/Manojkumar132006/lattice"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Manojkumar132006/lattice/releases/download/v#{version}/lattice-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b9d5d8a8ae9168c460f20fa3da2c30fc5fda59f47684a6bdce7b9399fbd15ff1"
    end
    on_intel do
      url "https://github.com/Manojkumar132006/lattice/releases/download/v#{version}/lattice-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "44046ac8dfb6af3365c7dafc7d306ac776eb94c3c4c1e56c9c176bbb4856a68a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Manojkumar132006/lattice/releases/download/v#{version}/lattice-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e7a17263177c82305d96709883d99ee45334cb5503198da45c0eeca5ac6adbc"
    end
  end

  def install
    bin.install "lt"
  end

  test do
    assert_match "lt", shell_output("#{bin}/lt --version")
    system "#{bin}/lt", "init", testpath
    assert_predicate testpath/".lt", :exist?
  end
end
