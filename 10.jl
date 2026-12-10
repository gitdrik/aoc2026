using DataStructures

open("10.txt") do f
    maps = split.(split(strip(read(f, String)), "\n\n"),"\n")
    p1, p2 = [], []
    for m ∈ maps
        M = collect.(m)
        rows, cols = 1:length(M), 1:length(M[1])
        robots = [(r, c) for r∈rows for c∈cols if M[r][c]=='@']

        MEM = Dict{Tuple{Int,Int}, Int}()
        function toshelter(pos)
            pos ∈ keys(MEM) && return MEM[pos]
            Q = [(0, pos)]
            seen = Set{Tuple{Int,Int}}()
            while !isempty(Q)
                steps, (r, c) = popfirst!(Q)
                if M[r][c]=='S'
                    MEM[pos] = steps
                    return steps
                end
                (r, c) ∈ seen && continue
                push!(seen, (r, c))
                for (dr, dc) ∈ [(1, 0), (0, 1), (-1, 0), (0, -1)]
                    M[r+dr][c+dc]=='#' && continue
                    push!(Q, (steps+1, (r+dr, c+dc)))
                end
            end
        end
        push!(p1, sum(toshelter.(robots)))

        ans = 0
        Q2 = SortedSet([(0, 0, robots)])
        seen2 = Set{Vector{Tuple{Int, Int}}}()
        while !isempty(Q2)
            _, steps, robots = popfirst!(Q2)
            if all(M[r][c]=='S' for (r, c)∈robots)
                push!(p2, steps)
                break
            end
            robots ∈ seen2 && continue
            push!(seen2, robots)
            for (dr, dc) ∈ [(1, 0), (0, 1), (-1, 0), (0, -1)]
                nrobots = Vector{Tuple{Int,Int}}()
                for (r, c) ∈ robots
                    nr, nc = r+dr, c+dc
                    if M[nr][nc]=='#'
                        nr, nc = r, c
                    end
                    push!(nrobots, (nr, nc))
                end
                if nrobots ∉ seen2
                    bestest = maximum(toshelter.(nrobots))
                    push!(Q2, (bestest+steps+1, steps+1, nrobots))
                end
            end
        end
    end
    println("Part 1: ", prod(p1))
    println("Part 2: ", prod(p2))
end