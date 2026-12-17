class De < Formula
  desc "Short description of de"
  homepage "https://gitlab.ozon.ru/alsedovy/de"
  head "ssh://git@gitlab.ozon.ru/alsedovy/de.git", branch: "main"
  license "MIT"

  deny_network_access!

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/de --version")
  end
end