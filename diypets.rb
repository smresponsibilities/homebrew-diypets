class Diypets < Formula
  desc "Cross-platform desktop mascot engine in Rust with multi-pet herds, 2D/SVG studio, and MCP server"
  homepage "https://shivammahajan.com/diypets/"
  version "0.4.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smresponsibilities/diypets/releases/download/v0.4.4/diypets-aarch64-apple-darwin.tar.gz"
      sha256 "2f3af8b870fd154ee11ce35b12627cf4cc324b8ec67c0cd2620a359bb439bad2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smresponsibilities/diypets/releases/download/v0.4.4/diypets-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bec0b5ef5a8664cbc4be40c12ad70b3bc5f7d616ad6cefa618f293a4c791c0e"
    end
  end

  def install
    %w[diypets diypets-settings diypets-creator].each do |name|
      executable = Dir["**/#{name}"].find { |path| File.file?(path) }
      odie "Missing packaged executable: #{name}" unless executable
      bin.install executable
    end
  end

  test do
    %w[diypets diypets-settings diypets-creator].each do |name|
      assert_predicate bin/name, :executable?
    end
    assert_match version.to_s, shell_output("#{bin}/diypets --version")
  end
end
