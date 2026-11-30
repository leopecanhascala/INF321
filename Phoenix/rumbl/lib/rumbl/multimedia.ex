defmodule Rumbl.Multimedia do
  @moduledoc """
  This is the Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos() do
    [
      %Video{
        id: "1",
        title: "DEATH STRANDING 2: On The Beach - Início de Gameplay no PS5 Pro!!! | Dublado em Português PT-BR",
        url: "https://youtu.be/HY6hJxTcYsA?si=RoyTgcZFIZrtIfCz&t=853"
      },
      %Video{
        id: "2",
        title: "how companies act when you own physical media",
        url: "https://www.youtube.com/watch?v=kjtxjsxIaGI"
      },
      %Video{
        id: "3",
        title: "Olivia Rodrigo - drop dead (acoustic)",
        url: "https://www.youtube.com/watch?v=f3zv0-zOqak"
      }
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
