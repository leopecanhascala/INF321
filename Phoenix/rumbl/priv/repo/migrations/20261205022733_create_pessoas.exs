defmodule Rumbl.Repo.Migrations.CreatePessoas do
  use Ecto.Migration

  def change do
    create table(:pessoas) do
      add :nome, :string, null: false
      timestamps()
    end
  end
end
