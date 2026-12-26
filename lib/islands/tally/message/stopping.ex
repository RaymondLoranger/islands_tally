defmodule Islands.Tally.Message.Stopping do
  alias IO.ANSI.Plus, as: ANSI
  alias Islands.{PlayerID, Tally}

  @spec message(PlayerID.t(), Tally.t()) :: ANSI.ansilist()
  def message(player_id, %Tally{request: {:stop, player_id}}) do
    [
      :dark_green_background,
      :light_white,
      "You are stopping the game..."
    ]
  end

  def message(_player_id, %Tally{request: {:stop, _stopper_id}}) do
    [
      :dark_green_background,
      :light_white,
      "Opponent is stopping the game..."
    ]
  end
end
