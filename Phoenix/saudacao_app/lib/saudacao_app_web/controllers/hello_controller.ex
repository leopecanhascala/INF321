defmodule SaudacaoAppWeb.HelloController do
  use SaudacaoAppWeb, :controller

  def saudacao(conn, %{"lang" => "pt", "name" => name}) do
      mensagem = "Olá, #{String.capitalize(name)}!"

      conn
      |> put_root_layout(html: false)
      |> render(:saudacao, mensagem: mensagem, layout: false)
  end

  def saudacao(conn, %{"lang" => "en", "name" => name}) do
      mensagem = "Hello, #{String.capitalize(name)}!"

      conn
      |> put_root_layout(html: false)
      |> render(:saudacao, mensagem: mensagem, layout: false)
  end

  def saudacao(conn, %{"lang" => "fr", "name" => name}) do
      mensagem = "Salut, #{String.capitalize(name)}!"

      conn
      |> put_root_layout(html: false)
      |> render(:saudacao, mensagem: mensagem, layout: false)
  end

  # Fallback para outros idiomas
  def saudacao(conn, _params) do
      conn
      |> put_status(:bad_request)
      |> text("Idioma não suportado. Utilize apenas 'pt', 'en' ou 'fr'.")
  end
end
