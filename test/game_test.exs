defmodule GameTest do
  alias Gambit.Game
  alias Gambit.Board

  use ExUnit.Case
  doctest Gambit.Game

  describe "new/0" do
    test "creates default game" do
      assert Game.new() ==
               {:ok, %Game{turn: :white, status: :in_progress, board: Board.new!(:default)}}
    end
  end

  describe "new!/0" do
    test "creates default game" do
      {:ok, game} = Game.new()
      assert Game.new!() == game
    end
  end
end
