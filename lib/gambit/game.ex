defmodule Gambit.Game do
  @moduledoc """
  Represents the state of a chess game,
  including the current board, whose turn it is, and the game status.

  It provides functions to create a new game with the standard initial setup.
  """

  alias Gambit.Board

  @typedoc "Represents which player's turn it is."
  @type turn :: :white | :black

  @typedoc "The current status of the game."
  @type status :: :in_progress | :stalemate | :checkmate

  @typedoc """
  The game state structure.

  ## Fields
    - `board`: The current state of the chess board.
    - `turn`: The player whose turn it is to move.
    - `status`: The current game status.
  """
  @type t :: %__MODULE__{
          board: Board.t(),
          turn: turn(),
          status: status()
        }

  defstruct board: Board.new!(:default), turn: :white, status: :in_progress

  @doc """
  Creates a new `Gambit.Game` struct with a default chess board,
  white to move, and the game status set to `:in_progress`.

  ## Examples

      iex> game = Gambit.Game.new!()
      iex> game.turn
      :white

  """
  def new! do
    %__MODULE__{}
  end

  @doc """
  Creates a new `Gambit.Game` wrapped in an `:ok` tuple.

  Useful for APIs that return tagged tuples to indicate success or failure.

  ## Examples

      iex> {:ok, game} = Gambit.Game.new()
      iex> game.status
      :in_progress

  """
  def new do
    {:ok, new!()}
  end
end
