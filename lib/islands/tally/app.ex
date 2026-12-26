defmodule Islands.Tally.App do
  use Application
  use PersistConfig

  alias __MODULE__
  alias IO.ANSI.Table

  @headers get_env(:headers)
  @left_options get_env(:left_options)
  @right_options get_env(:right_options)

  @spec start(Application.start_type(), term) :: {:ok, pid}
  def start(_start_type, _start_args = :ok) do
    {:ok, _pid} = Table.start(@headers, @left_options)
    {:ok, _pid} = Table.start(@headers, @right_options)
    Supervisor.start_link([], strategy: :one_for_one, name: App)
  end
end
