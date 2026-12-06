defmodule Rumbl.Repo.Migrations.CreateLivros do
  use Ecto.Migration

  def change do
    create table(:livros) do
      add :titulo, :string, null: false
      add :pessoa_id,
        references(:pessoas, on_delete: :delete_all),
        null: false
      timestamps()
    end
    create index(:livros, [:pessoa_id])
  end
end
