open("02.txt") do f
    l = readline(f)
    color = Dict((b, a) for (a, b) ∈ enumerate("roygbv"))
    pos = 1
    for c ∈ l 
        pos += mod1(color[c]-mod1(pos, 6), 6)
    end
    println("Part 1: ", pos-1)
    println("Part 2: ", 6*length(l)-5)
end