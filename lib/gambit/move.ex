defmodule Gambit.Move do
  @moduledoc """
    Represents a move from one square to another on the board

    The Move struct carries information about the move itself, the
    board and the validity of the move
  """
  alias Gambit.Piece
  alias Gambit.Move.Pawn
  alias Gambit.Board
  alias Gambit.Game

  # Behavior to the other modules that implements the valid_moves
  @callback valid_moves(Piece.t(), Game.t(), Board.position()) :: list(Board.position())

  @type t :: %{game: Game.t(), from: Board.position(), to: Board.position()}
  defstruct game: nil,
            from: nil,
            to: nil,
            piece: nil,
            valid?: false,
            done?: false

  @doc """
  Creates new chess move and validates it

  ## Examples:

      iex> game = Gambit.Game.new!()
      iex> move = Gambit.Move.new!(game, {2,1}, {3,1})
      iex> move.from
      {2,1}
      iex> move.to
      {3,1}
      iex> move.valid?
      true

      iex> game = Gambit.Game.new!()
      iex> invalid_move = Gambit.Move.new!(game, {2,1}, {9,4})
      iex> invalid_move.valid?
      false

  """

  def new!(%Game{} = game, from, to) do
    %__MODULE__{
      game: game,
      from: from,
      to: to
    }
    |> parse_piece()
    |> validate()
  end

  def parse_piece(%{game: game, from: from} = move) do
    piece = game.board |> Board.get_piece!(from)
    move |> Map.put(:piece, piece)
  end

  def validate(%{game: game, from: from, to: to, piece: piece} = move) do
    if valid_moves(piece, game, from) |> Enum.member?(to) do
      move |> Map.put(:valid?, true)
    else
      move
    end
  end

  @spec valid_moves(Piece.t(), Game.t(), Board.position()) :: list(Board.position())

  defp valid_moves(
         %Piece{type: :pawn} = piece,
         game,
         position
       ),
       do: Pawn.valid_moves(piece, game, position)

  defp valid_moves(
         _,
         _,
         _
       ),
       do: []

  @doc """
  Returns a list of valid moves for the given chess piece from its current position

  It evaluates possible moves according to standard chess rules for the
  piece's type and color, considering the current game state. It accounts for:

  ## Parameters

  * `game` – The current game state, including board layout, piece positions, and game history.
  * `position` – The current position of the piece.

  ## Returns

  * A list of positions to which the piece can legally move.


  ### Examples:

      iex> game = Gambit.Game.new!()
      iex> Gambit.Move.valid_moves(game, {2,1})
      [{3,1}, {4,1}]
  """
  @spec valid_moves(Game.t(), Board.position()) :: list(Board.position())
  def valid_moves(game, position) do
    piece = Board.get_piece!(game.board, position)
    valid_moves(piece, game, position)
  end

  @doc """
  Make the move on the board

  ## Examples:

      iex> game = Gambit.Game.new!()
      iex> move = Gambit.Move.new!(game, {2,1}, {3,1})
      iex> move.done?
      false
      iex> new_move = Gambit.Move.make_move!(move)
      iex> new_move.done?
      true
      iex> Gambit.Board.get_piece!(move.game.board,{2,1})
      iex> nil
  """
  @spec make_move!(t()) :: t() | {:error, :invalid_move}
  def make_move!(%{from: from, to: to, piece: piece, valid?: true, done?: false} = move) do
    move
    |> put_in([Access.key!(:game), Access.key!(:board), from], nil)
    |> put_in([Access.key!(:game), Access.key!(:board), to], piece)
    |> Map.put(:done?, true)
  end

  def make_move!(_) do
    {:error, :invalid_move}
  end
end
