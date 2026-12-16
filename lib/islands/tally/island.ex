defmodule Islands.Tally.Island do
  alias Islands.Island

  @doc """
  Formats `island_type`.

  ## Examples

      iex> alias Islands.Tally.Island
      iex> Island.format(:atoll)
      "ATOLL"
  """
  @spec format(Island.type()) :: String.t()
  def format(island_type),
    do: Atom.to_string(island_type) |> String.upcase()
end
