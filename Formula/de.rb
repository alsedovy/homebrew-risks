class De < Formula
  desc "Short description of de"
  homepage "https://github.com/alsedovy/de"
  head "https://github.com/alsedovy/de.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/de --version")
  end
end