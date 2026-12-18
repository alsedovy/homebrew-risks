class BozonAirflowMcp < Formula
  desc "MCP сервер для Airflow"
  homepage "https://gitlab.ozon.ru/alsedovy/bozon-airflow-mcp"
  license "MIT"
  head "https://homebrew:gldt-kfgkoj4koEBRz2NE91yb@gitlab.ozon.ru/alsedovy/bozon-airflow-mcp.git", branch: "master"

  depends_on "go" => :build

  deny_network_access!

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bozon-airflow-mcp --version")
  end
end
