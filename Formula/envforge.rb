class Envforge < Formula
  desc "AI-safe environment manager and secret provider CLI"
  homepage "https://envforge.tech"
  url "https://github.com/emreerinc/envforge/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "b94466f7f797e52f945ef437b9625a34a70eef082a59aa53ccd0147a9d1eca8b"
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
