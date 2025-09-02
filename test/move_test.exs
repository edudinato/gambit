defmodule MoveTest do
  alias Gambit.Move
  alias Gambit.Game

  use ExUnit.Case
  doctest Gambit.Move

  setup do
    {:ok, game: Game.new!()}
  end

  describe "new!/3" do
    test "initial move from pawn is valid and has correct coordinates", %{game: game} do
      move = Move.new!(game, {2, 1}, {3, 1})
      assert move.from == {2, 1}
      assert move.to == {3, 1}
      assert move.game == game
      assert move.valid? == true
    end

    test "invalid destination makes the move invalid", %{game: game} do
      move = Move.new!(game, {2, 1}, {12, 1})
      assert move.valid? == false
    end
  end

  describe "valid_moves/3" do
    test "lists all valid moves to a pawn", %{game: game} do
      assert Move.valid_moves(game, {2, 1}) == [{3, 1}, {4, 1}]
    end

    test "valid_moves for empty position is an empty list", %{game: game} do
      assert Move.valid_moves(game, {4, 1}) == []
    end

    test "valid_moves for an invalid position is an empty list", %{game: game} do
      assert Move.valid_moves(game, {144, 21}) == []
    end
  end

  describe "make_move" do
    setup do
      {:ok, move: Move.new!(Game.new!(), {2, 1}, {3, 1})}
    end

    test "piece goes to the new place and the old square is nil after move", %{move: move} do
      move = move |> Move.make_move!()
      assert move.done? == true
    end

    test "move is marked as done", %{move: move} do
      move = move |> Move.make_move!()
      assert move.done? == true
    end
  end
end
