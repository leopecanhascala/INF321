defmodule RumblWeb.Auth do
  import Plug.Conn

  alias Rumbl.Accounts

  def init(opts), do: opts

  def call(conn, _opts) do
    user_id = get_session(conn, :user_id)
    user = user_id && Accounts.get_user(user_id)

    assign(conn, :current_user, user)
  end

  def login(conn, user) do
    conn
    |> assign(:current_user, user) # 1. Armazena no conn.assigns
    |> put_session(:user_id, user.id) # 2. Grava user.id na sessão
    |> configure_session(renew: true) # 3. Renova ID da sessão
  end

  def logout(conn) do
    configure_session(conn, drop: true)
    # Elimina a sessão do servidor
  end


end
