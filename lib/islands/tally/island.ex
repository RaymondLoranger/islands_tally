defmodule Islands.Tally.Island do
  @moduledoc """
  Formats island types for display.
  """

  alias Islands.Island

  @doc """
  Formats `island_type` for display.

  ## Examples

      iex> alias Islands.Tally.Island
      iex> Island.format(:atoll)
      "ATOLL"
  """
  @spec format(Island.type()) :: String.t()
  def format(:atoll), do: "ATOLL"
  def format(:dot), do: "DOT"
  def format(:l_shape), do: "L-SHAPE"
  def format(:s_shape), do: "S-SHAPE"
  def format(:square), do: "SQUARE"
end
