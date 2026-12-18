class De < Formula
  desc "Удобный набор инструментов для DE"
  homepage "https://gitlab.ozon.ru/alsedovy/de"
  license "MIT"
  head "https://homebrew:gldt-ideHkdBJxroTqE9XpqmM@gitlab.ozon.ru/alsedovy/de.git", branch: "master"

  deny_network_access!

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/de --version")
  end
end
