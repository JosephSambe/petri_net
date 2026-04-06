defmodule PetriNetTest do
  use ExUnit.Case
  doctest PetriNet

  # Helpers para no repetir código en las pruebas
  def marcado_inicial, do: MapSet.new([:p0])
  def marcado_esperado_tras_a, do: MapSet.new([:p1, :p2])

  describe "Pruebas con Listas (ex1l)" do
    test "enablement inicial (solo 'a' habilitada)" do
      assert PetriNet.enablement(PetriNet.ex1l(), marcado_inicial()) == MapSet.new([:a])
    end

    test "fire de la transición 'a'" do
      assert PetriNet.fire(PetriNet.ex1l(), marcado_inicial(), :a) == marcado_esperado_tras_a()
    end
  end

  describe "Pruebas con Mapas (ex1m)" do
    test "enablement inicial (solo 'a' habilitada)" do
      assert PetriNet.enablement(PetriNet.ex1m(), marcado_inicial()) == MapSet.new([:a])
    end

    test "fire de la transición 'a'" do
      assert PetriNet.fire(PetriNet.ex1m(), marcado_inicial(), :a) == marcado_esperado_tras_a()
    end
  end
end
