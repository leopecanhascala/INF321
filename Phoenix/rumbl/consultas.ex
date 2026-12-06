import Ecto.Query

query =
  from l in Hello.Livro, p in Hello.Pessoa,
  where: l.pessoa_id == p.id and p.nome == "Lucas Vegi",   # Faz o JOIN
  select: l

Hello.Repo.all(query)




# -- SQL Equivalente (Conceitual)

# SELECT l.*
# FROM livros AS l, pessoas AS p
# WHERE l.pessoa_id = p.id AND p.nome = 'Lucas Vegi';
