defmodule Hello.Pessoa do
  use Ecto.Schema
  import Ecto.Changeset

  schema "pessoas" do
    field :nome, :string
    has_many :livros, Hello.Livro
    timestamps()
  end
end
