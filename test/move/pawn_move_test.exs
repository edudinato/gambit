defmodule PawnMoveTest do
  alias Gambit.Board
  alias Gambit.Move
  alias Gambit.Piece
  alias Gambit.Move.Pawn
  alias Gambit.Game
  use ExUnit.Case
  doctest Gambit.Move.Pawn

  describe "valid_moves/3" do
    setup do
      {:ok, game: Game.new!(), white_pawn: %Piece{type: :pawn, color: :white}}
    end

    test "pawn can move forward two squares on first move", %{game: game, white_pawn: white_pawn} do
      assert Pawn.valid_moves(white_pawn, game, {2, 1}) == [{3, 1}, {4, 1}]
    end

    test "pawn can move forward one square on second move", %{game: game, white_pawn: white_pawn} do
      %{game: new_game} = Move.new!(game, {2, 1}, {3, 1}) |> Move.make_move!()
      assert Pawn.valid_moves(white_pawn, new_game, {3, 1}) == [{4, 1}]
    end

    test "white pawn can capture to the right diagonal", %{game: game} do
      new_board = Board.put_piece!(game.board, {3, 3}, %Piece{type: :rook, color: :black})
      new_game = Map.put(game, :board, new_board)
      valid_moves = Pawn.valid_moves(%Piece{type: :pawn, color: :white}, new_game, {2, 2})
      assert valid_moves == [{3, 2}, {4, 2}, {3, 3}]
    end

    test "black pawn can capture to the right diagonal ", %{game: game} do
      new_board = Board.put_piece!(game.board, {6, 4}, %Piece{type: :rook, color: :white})
      new_game = Map.put(game, :board, new_board)
      valid_moves = Pawn.valid_moves(%Piece{type: :pawn, color: :black}, new_game, {7, 5})
      assert valid_moves == [{6, 5}, {5, 5}, {6, 4}]
    end

    test "white pawn can capture to the left diagonal", %{game: game} do
      new_board = Board.put_piece!(game.board, {3, 5}, %Piece{type: :queen, color: :black})
      new_game = Map.put(game, :board, new_board)
      valid_moves = Pawn.valid_moves(%Piece{type: :pawn, color: :white}, new_game, {2, 6})
      assert valid_moves == [{3, 6}, {4, 6}, {3, 5}]
    end

    test "black pawn can capture to the left diagonal", %{game: game} do
      new_board = Board.put_piece!(game.board, {6, 6}, %Piece{type: :rook, color: :white})
      new_game = Map.put(game, :board, new_board)
      valid_moves = Pawn.valid_moves(%Piece{type: :pawn, color: :black}, new_game, {7, 5})
      assert valid_moves == [{6, 5}, {5, 5}, {6, 6}]
    end
  end
end
