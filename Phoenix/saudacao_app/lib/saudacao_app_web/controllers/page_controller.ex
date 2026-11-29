defmodule SaudacaoAppWeb.PageController do
  use SaudacaoAppWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
