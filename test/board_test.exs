defmodule BoardTest do
  alias Gambit.Piece
  alias Gambit.Board

  use ExUnit.Case
  doctest Gambit.Board

  setup do
    {:ok, default_board} = Board.new(:default)
    {:ok, empty_board} = Board.new(:empty)
    {:ok, empty_board: empty_board, default_board: default_board}
  end

  describe "new/1" do
    test "creates empty board when :empty is passed", %{empty_board: board} do
      assert map_size(board) === 64

      assert board[{1, 1}] == nil
      assert board[{3, 5}] == nil
      assert board[{8, 8}] == nil
    end

    test "creates default board with pieces when new(:default) is passed", %{default_board: board} do
      assert map_size(board) === 64

      assert board[{1, 1}] == %Piece{type: :rook, color: :white}
      assert board[{2, 1}] == %Piece{type: :pawn, color: :white}
      assert board[{1, 3}] == %Piece{type: :bishop, color: :white}
      assert board[{1, 2}] == %Piece{type: :knight, color: :white}
      assert board[{1, 4}] == %Piece{type: :queen, color: :white}
      assert board[{1, 5}] == %Piece{type: :king, color: :white}

      assert board[{8, 1}] == %Piece{type: :rook, color: :black}
      assert board[{7, 1}] == %Piece{type: :pawn, color: :black}
      assert board[{7, 7}] == %Piece{type: :pawn, color: :black}
      assert board[{8, 8}] == %Piece{type: :rook, color: :black}
      assert board[{8, 4}] == %Piece{type: :queen, color: :black}
      assert board[{8, 5}] == %Piece{type: :king, color: :black}
    end
  end

  describe "new!/1" do
    test "creates empty board when :empty is passed",
         %{
           empty_board: empty_board
         } do
      assert Board.new!(:empty) == empty_board
    end

    test "creates default board when :default is passed",
         %{default_board: default_board} do
      assert Board.new!(:default) == default_board
    end
  end

  describe "get_piece!/2" do
    test "piece from correct position", %{default_board: board} do
      assert Board.get_piece!(board, {1, 1}) == %Piece{type: :rook, color: :white}
      assert Board.get_piece!(board, {8, 3}) == %Piece{type: :bishop, color: :black}
    end

    test "nil return on empty squares", %{default_board: board} do
      assert Board.get_piece!(board, {3, 1}) == nil
      assert Board.get_piece!(board, {6, 3}) == nil
    end

    test "throws error on invalid squares", %{default_board: board} do
      assert Board.get_piece!(board, {9, 1}) == :invalid
      assert Board.get_piece!(board, {2, 13}) == :invalid
    end
  end

  describe "put_piece!/3" do
    setup do
      {:ok, board: Board.new!(:default)}
    end

    test "piece is placed on correct square", %{board: board} do
      rook = %Piece{type: :rook, color: :black}
      assert Board.get_piece!(board, {4, 4}) == nil
      new_board = Board.put_piece!(board, {4, 4}, rook)
      assert Board.get_piece!(new_board, {4, 4}) == rook
    end
  end
end
