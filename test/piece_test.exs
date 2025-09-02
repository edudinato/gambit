defmodule PieceTest do
  alias Gambit.Piece

  use ExUnit.Case
  doctest Gambit.Piece

  describe "new/1" do
    test "creates new white pawn" do
      assert Piece.new(:pawn, :white) == {:ok, %Piece{type: :pawn, color: :white}}
    end

    test "creates new black bishop" do
      assert Piece.new(:bishop, :black) == {:ok, %Piece{type: :bishop, color: :black}}
    end

    test "creates new white knight" do
      assert Piece.new(:knight, :white) == {:ok, %Piece{type: :knight, color: :white}}
    end

    test "returns type error for invalid type" do
      assert Piece.new(:butterfly, :white) == {:error, :invalid_piece}
    end

    test "returns color error for invalid color" do
      assert Piece.new(:rook, :brown) == {:error, :invalid_piece}
    end
  end
end
