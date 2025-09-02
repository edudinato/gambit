defmodule Gambit.Move.Pawn do
  @moduledoc """
  Pawn move validation
  """

  alias Gambit.Move
  alias Gambit.Piece
  alias Gambit.Game
  alias Gambit.Board

  @behaviour Move

  @doc """
  List valid moves of a pawn on a board

  ## Parameters:

  * `Piece`
  """
  @spec valid_moves(Piece.t(), Game.t(), Board.position()) :: list(Board.position())
  def valid_moves(
        %Piece{color: color},
        %Game{} = %{board: board},
        position
      ) do
    # Valid moves for the pawn:
    # - one move forward, if no piece on the way (IMPLEMENTED)
    # - two stes forward (only on the first move of the pawn) (IMPLEMENTED)
    # - En passant (NOT implemented, waiting the game history mode to get last move of opponent)
    one_forward = one_forward(board, color, position)
    two_forward = two_forward(board, color, position)
    right_capture = right_capture(board, color, position)
    left_capture = left_capture(board, color, position)
    one_forward ++ two_forward ++ right_capture ++ left_capture
  end

  defp one_forward(board, color, {row, col}) do
    step = step(color)

    if is_nil(Board.get_piece!(board, {row + step, col})), do: [{row + step, col}], else: []
  end

  defp two_forward(board, color, {row, col}) do
    step = step(color)

    first_move = (color == :white and row == 2) or (color == :black and row == 7)

    if is_nil(Board.get_piece!(board, {row + step, col})) and
         is_nil(Board.get_piece!(board, {row + 2 * step, col})) and first_move,
       do: [{row + step * 2, col}],
       else: []
  end

  defp right_capture(board, color, {row, col}) do
    step = step(color)

    with piece_on_diagonal = %Piece{} <- Board.get_piece!(board, {row + step, col + step}),
         true <- Map.get(piece_on_diagonal, :color) != color,
         true <- Map.get(piece_on_diagonal, :type) != :king do
      [{row + step, col + step}]
    else
      _ -> []
    end
  end

  defp left_capture(board, color, {row, col}) do
    step = step(color)

    with piece_on_diagonal = %Piece{} <- Board.get_piece!(board, {row + step, col - step}),
         true <- Map.get(piece_on_diagonal, :color) != color,
         true <- Map.get(piece_on_diagonal, :type) != :king do
      [{row + step, col - step}]
    else
      _ -> []
    end
  end

  defp step(:white), do: 1
  defp step(:black), do: -1
end
