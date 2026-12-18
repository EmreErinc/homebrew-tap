class Envforge < Formula
  desc "AI-safe environment manager and secret provider CLI"
  homepage "https://envforge.tech"
  url "https://github.com/emreerinc/envforge/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "4c89f3cf563c180aa5825eab17fdedef3e7a261691f0541c64843df1a158c1f5"
  license "Elastic-2.0"
  head "https://github.com/emreerinc/envforge.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    # Generate and install shell completions
    generate_completions_from_executable(bin/"envforge", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "envforge", shell_output("#{bin}/envforge --version")
  end
end
