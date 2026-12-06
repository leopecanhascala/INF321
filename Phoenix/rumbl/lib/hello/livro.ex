defmodule Hello.Livro do
  use Ecto.Schema
  import Ecto.Changeset
  
  schema "livros" do
    field :titulo, :string
    belongs_to :pessoa, Hello.Pessoa
    timestamps()
  end
end
