defmodule GambitTest do
  use ExUnit.Case
  doctest Gambit

  test "greets the world" do
    assert Gambit.hello() == :world
  end
end
