defmodule HelloWeb.HelloController do
  use HelloWeb, :controller

  def world(conn, _params) do
    render(conn, :world, page_title: "Olá Mundo", page_title_suffix: " - INF321")
  end
end
