defmodule Islands.Tally.Tile do
  @moduledoc """
  Creates a tile from a cell value.
  """

  alias IO.ANSI.Plus, as: ANSI

  @tiles [
    atoll: {:sandy_brown, "<a>"},
    dot: {:teak, "<d>"},
    l_shape: {:tenne, "<l>"},
    s_shape: {:khaki, "<s>"},
    square: {:chocolate, "<q>"},
    atoll_hit: {:islamic_green, ">a<"},
    dot_hit: {:spring_green, ">d<"},
    l_shape_hit: {:dark_green, ">l<"},
    s_shape_hit: {:pale_green, ">s<"},
    square_hit: {:lawn_green, ">q<"},
    hit: {:islamic_green, ">h<"},
    miss: {:mortar, "<m>"},
    board_miss: {:mortar, "<m>"},
    nil: {:dodger_blue, "<o>"}
  ]

  @typedoc "Valid cell values for a board or guesses grid"
  @type cell_value ::
          unquote(
            @tiles
            |> Keyword.keys()
            |> Enum.reverse()
            |> Enum.reduce(&{:|, [], [&1, &2]})
          )

  @doc """
  Formats `cell_value` as a tile with embedded ANSI escape sequences.

  ## Examples

      iex> alias Islands.Tally.Tile
      iex> Tile.new(:atoll) # => A sandy brown tile
      [[[[[] | "\e[38;5;215m"] | "\e[48;5;215m"], "<a>"] | "\e[0m"]

      iex> alias Islands.Tally.Tile
      iex> Tile.new(:atoll_hit) # => An islamic green tile
      [[[[[] | "\e[38;5;34m"] | "\e[48;5;34m"], ">a<"] | "\e[0m"]
  """
  @spec new(cell_value) :: IO.chardata()
  def new(cell_value)

  for {cell_value, {color, marker}} <- @tiles do
    bg_color = :"#{color}_background"

    def new(unquote(cell_value)) do
      # Background color same as foreground color making `marker` invisible...
      ANSI.format([unquote(color), unquote(bg_color), unquote(marker)], true)
    end
  end
end
