defmodule Gambit.Board do
  alias Gambit.Piece

  @rows 1..8
  @cols 1..8
  @moduledoc """
  Represents a chess board

  Positions use 1-based indexing (1..8) for both row and column
  """
  @type position :: {1..8, 1..8}
  @type t :: %{position() => Piece.t() | nil}

  @doc """
  Creates a new 8x8 chess board.

  - `:empty` returns a board with positions as values (empty board).
  - `:default` returns a standard chess starting position.

  ## Examples

      iex> {:ok, board} = Gambit.Board.new(:empty)
      iex> board[{1, 1}]
      nil

      iex> board  = Gambit.Board.new!(:default)
      iex> board[{1, 1}]
      %Gambit.Piece{type: :rook, color: :white}
  """
  def new(:empty), do: {:ok, empty_board()}
  def new(:default), do: {:ok, default_board()}
  def new(_), do: {:error, :invalid_board}

  def new!(param) do
    {:ok, board} = new(param)
    board
  end

  defp empty_board() do
    for row <- @rows, col <- @cols, into: %{} do
      {{row, col}, nil}
    end
  end

  defp default_board() do
    for row <- @rows, col <- @cols, into: %{} do
      {{row, col}, default_square(row, col)}
    end
  end

  defp default_square(1, 1), do: Piece.new!(:rook, :white)
  defp default_square(1, 2), do: Piece.new!(:knight, :white)
  defp default_square(1, 3), do: Piece.new!(:bishop, :white)
  defp default_square(1, 4), do: Piece.new!(:queen, :white)
  defp default_square(1, 5), do: Piece.new!(:king, :white)
  defp default_square(1, 6), do: Piece.new!(:bishop, :white)
  defp default_square(1, 7), do: Piece.new!(:knight, :white)
  defp default_square(1, 8), do: Piece.new!(:rook, :white)

  defp default_square(2, col) when col in 1..8, do: Piece.new!(:pawn, :white)
  defp default_square(7, col) when col in 1..8, do: Piece.new!(:pawn, :black)

  defp default_square(8, 1), do: Piece.new!(:rook, :black)
  defp default_square(8, 2), do: Piece.new!(:knight, :black)
  defp default_square(8, 3), do: Piece.new!(:bishop, :black)
  defp default_square(8, 4), do: Piece.new!(:queen, :black)
  defp default_square(8, 5), do: Piece.new!(:king, :black)
  defp default_square(8, 6), do: Piece.new!(:bishop, :black)
  defp default_square(8, 7), do: Piece.new!(:knight, :black)
  defp default_square(8, 8), do: Piece.new!(:rook, :black)

  defp default_square(_row, _col), do: nil

  @doc """
  Return a %Piece{} from a given square on the board

  ## Examples:

      iex> board = Gambit.Board.new!(:default)
      iex> Board.get_piece!(board, {1,1})
      %Piece{type: :rook, color: :white}

      iex> board = Gambit.Board.new!(:default)
      iex> Board.get_piece!(board,{10,3})
      :invalid
  """
  @spec get_piece!(t(), position()) :: Piece.t() | nil | :invalid
  def get_piece!(board, {row, col}) when row in @rows and col in @cols do
    board
    |> Map.get({row, col})
  end

  def get_piece!(_board, _), do: :invalid

  @doc """
  Removes a piece from the board at the given position.

  If the position is valid and contains a piece, the piece is removed (replaced with `nil`).
  If the position is valid but already empty, the original board is returned unchanged.
  If the position is invalid, the atom `:invalid` is returned.

  ## Examples

      iex> board = Gambit.Board.new!(:default)
      iex> board[{8,1}]
      %Piece{type: :rook, color: :black}
      iex> result = Gambit.Board.remove_piece!(board, {8,1})
      iex> result[{8,1}]
      nil

      iex> board = Gambit.Board.new!(:default)
      iex> result = Gambit.Board.remove_piece!(board, {12,1})
      iex> result
      :invalid

      iex> board = Gambit.Board.new!(:default)
      iex> Gambit.Board.remove_piece!(board,{4,4}) == board

  """
  @spec remove_piece!(t(), position()) :: t() | :invalid
  def remove_piece!(board, position) do
    case get_piece!(board, position) do
      %Piece{} -> Map.put(board, position, nil)
      nil -> board
      x -> x
    end
  end

  @doc """
  Places a new piece on a specific position on the board.

  See the `Gambit.Move` module to move an existing piece.

  ## Parameters

    * `board` — the chess board
    * `position` — the position where the new piece will be placed
    * `piece` — the piece to be placed

  ## Returns

    * the updated board with the new piece placed
  """
  @spec put_piece!(t(), position(), Piece.t()) :: t()
  def put_piece!(board, position, %Piece{} = piece) do
    Map.put(board, position, piece)
  end

end
