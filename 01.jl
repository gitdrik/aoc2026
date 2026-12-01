using Counters
function run()
open("01.txt") do f
   c = parse.(Int, readlines(f)) |> counter |> collect_by_counts
   println("Part 1: ", prod(c[1:3]))
   println("Part 2: ", prod(c[end-2:end]))
end
end