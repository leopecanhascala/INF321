# defmodule Rumbl.Accounts.User do
#   defstruct [:id, :name, :username]
# end

defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :username, :string
    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :username])
    |> validate_required([:name, :username])
    |> validate_length(:username, min: 1, max: 20)
  end

  def password_changeset(user, params) do
    user
    |> cast(params, [:password])
    |> validate_length(:password, min: 6)
  end


end
