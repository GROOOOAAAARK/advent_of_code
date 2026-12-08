defmodule AdventOfCode.Adv2026.Day1.Commons do
  @spec trimAndTransform(String) :: Integer
  def trimAndTransform(element) do
    String.trim_trailing(element, "\n")
    |> String.to_integer()
  end

  @spec readAndParse(String) :: List
  def readAndParse(path) do
    File.stream!(
      path,
      :line
    )
    |> Stream.map(&trimAndTransform(&1))
    |> Enum.to_list()
  end

  @spec transformAndOrder(List, Atom) :: List
  def transformAndOrder(list, order) do
    Enum.sort_by(list, &Enum.frequencies(list)[&1], order)
    |> Enum.uniq()
    |> Enum.take(3)
  end

  @spec calculateResult(List) :: Integer
  def calculateResult(subList) do
    Enum.reduce(subList, 1, &(&1 * &2))
  end

  @spec convertAndDisplay(Integer) :: {:ok}
  def convertAndDisplay(result) do
    Integer.to_string(result)
    |> IO.puts()
  end
end
