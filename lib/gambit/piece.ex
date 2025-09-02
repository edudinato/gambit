defmodule Gambit.Piece do
  @moduledoc """
  Represents a chess piece with a type and color.
  """

  @enforce_keys [:type, :color]
  @type type :: :pawn | :rook | :knight | :bishop | :queen | :king
  @type color :: :white | :black

  @type t :: %__MODULE__{
          type: type(),
          color: color()
        }

  defstruct [:type, :color]

  @valid_types [:pawn, :rook, :knight, :bishop, :queen, :king]
  @valid_colors [:white, :black]

  @doc ~S"""
  Creates a new chess piece struct if both type and color are valid.

  ## Examples

      iex> Gambit.Piece.new(:pawn, :white)
      {:ok, %Gambit.Piece{type: :pawn, color: :white}}

      iex> Gambit.Piece.new(:unicorn, :white)
      {:error, :invalid_piece}

      iex> Gambit.Piece.new(:king, :blue)
      {:error, :invalid_piece}

      iex> Gambit.Piece.new(:dragon, :orange)
      {:error, :invalid_piece}

  """
  def new(type, color) when type in @valid_types and color in @valid_colors do
    {:ok, %__MODULE__{type: type, color: color}}
  end

  def new(_type, _color), do: {:error, :invalid_piece}

  def new!(type, color) do
    {:ok, piece} = new(type, color)
    piece
  end
end
