defmodule Islands.Tally.Point do
  @moduledoc """
  Formats board coordinates as human-readable points.
  """

  alias Islands.Coord

  @doc """
  Formats `row` and `col`.

  ## Examples

      iex> alias Islands.Tally.Point
      iex> Point.format(1, 10)
      "(1, 10)"
  """
  @spec format(Coord.row(), Coord.col()) :: String.t()
  def format(row, col), do: "(#{row}, #{col})"

  @spec format(Coord.t()) :: String.t()
  def format(%Coord{row: row, col: col}), do: format(row, col)
end
