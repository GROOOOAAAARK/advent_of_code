defmodule AdventOfCode.Adv2026.Day1.Partie1 do
  alias AdventOfCode.Adv2026.Day1.Commons

  @spec execute() :: {:ok}
  def execute do
    Commons.readAndParse("./lib/adv2026/day1/inputs")
    |> Commons.transformAndOrder(:desc)
    |> Commons.calculateResult()
    |> Commons.convertAndDisplay()
  end
end
