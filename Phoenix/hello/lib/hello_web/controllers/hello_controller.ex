defmodule HelloWeb.HelloController do
  use HelloWeb, :controller

  def world(conn, _params) do
    render(conn, :world, page_title: "Olá Mundo", page_title_suffix: " - INF321")
  end

  def hello(conn, %{"lang" => "pt", "name" => name}) do
    mensagem = "Olá, #{String.capitalize(name)}!"

    conn
    |> put_root_layour(html: false)
    |> render(:hello, mensagem: mensagem, layout: false)
  end

  def hello(conn, %{"lang" => "en", "name" => name}) do
    mensagem = "Hello, #{String.capitalize(name)}!"

    conn
    |> put_root_layour(html: false)
    |> render(:hello, mensagem: mensagem, layout: false)
  end

  def hello(conn, %{"lang" => "fr", "name" => name}) do
    mensagem = "Salut, #{String.capitalize(name)}!"

    conn
    |> put_root_layour(html: false)
    |> render(:hello, mensagem: mensagem, layout: false)
  end
end
