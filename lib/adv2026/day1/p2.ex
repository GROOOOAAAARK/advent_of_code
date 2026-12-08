defmodule AdventOfCode.Adv2026.Day1.Partie2 do
  alias AdventOfCode.Adv2026.Day1.Commons

  @spec execute() :: {:ok}
  def execute do
    Commons.readAndParse("./lib/adv2026/day1/inputs")
    |> Commons.transformAndOrder(:asc)
    |> Commons.calculateResult()
    |> Commons.convertAndDisplay()
  end
end
