defmodule PetriNet do
  @transiciones [:a, :b, :c, :d, :e]

  # --- DATOS DEL PROFESOR ---
  def ex1l do
    [
      [:p0, :a],
      [:p1, :b],
      [:p1, :d],
      [:p2, :c],
      [:p2, :d],
      [:p3, :e],
      [:p4, :e],
      [:a, :p1],
      [:a, :p2],
      [:b, :p3],
      [:c, :p4],
      [:d, :p3],
      [:d, :p4],
      [:e, :p5]
    ]
  end

  def ex1m do
    %{
      p0: MapSet.new([:a]),
      p1: MapSet.new([:b, :d]),
      p2: MapSet.new([:c, :d]),
      p3: MapSet.new([:e]),
      p4: MapSet.new([:e]),
      p5: MapSet.new([]),
      a: MapSet.new([:p1, :p2]),
      b: MapSet.new([:p3]),
      c: MapSet.new([:p4]),
      d: MapSet.new([:p3, :p4]),
      e: MapSet.new([:p5])
    }
  end


  def preset([_|_] = red, nodo) do
    for [origen, destino] <- red, destino == nodo, into: MapSet.new(), do: origen
  end

  def postset([_|_] = red, nodo) do
    for [origen, destino] <- red, origen == nodo, into: MapSet.new(), do: destino
  end

  def preset(%{} = red, nodo) do
    red
    |> Enum.filter(fn {_origen, destinos} -> MapSet.member?(destinos, nodo) end)
    |> Enum.map(fn {origen, _destinos} -> origen end)
    |> MapSet.new()
  end

  def postset(%{} = red, nodo) do
    Map.get(red, nodo, MapSet.new())
  end

  def is_enabled?(red, marcado, transicion) do
    pre = preset(red, transicion)
    if MapSet.size(pre) == 0 do
      false
    else
      MapSet.subset?(pre, marcado)
    end
  end

  def enablement(red, marcado) do
    Enum.filter(@transiciones, fn t -> is_enabled?(red, marcado, t) end)
    |> MapSet.new()
  end

  def fire(red, marcado, transicion) do
    if is_enabled?(red, marcado, transicion) do
      marcado
      |> MapSet.difference(preset(red, transicion))
      |> MapSet.union(postset(red, transicion))
    else
      marcado
    end
  end
end
