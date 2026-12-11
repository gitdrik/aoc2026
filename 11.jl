open("11.txt") do f
    I = split.(readlines(f), " if ")
    global acc = 2026
    for i ∈ I
        length(i)==2 && !eval(Meta.parse(i[2])) && continue
        eval(Meta.parse(i[1]))
    end
    println("Part 1: ", acc)

    ranges = [2026:2026]
    for i ∈ reverse(I)
        if startswith(i[1], "acc = acc + ")
            n = parse(Int, i[1][13:end])
            typeA = true
        else
            @assert endswith(i[1], " - acc")
            n = parse(Int, i[1][7:end-6])
            typeA = false
        end
        nranges = empty(ranges)
        for r ∈ ranges
            nr = typeA ? r .- n : n-r.stop:n-r.start
            if length(i)==1
                push!(nranges, nr)
                continue
            else
                n2 = parse(Int, i[2][7:end])
                if i[2][5]=='<'
                    if nr.stop < n2
                        push!(nranges, nr)
                    elseif nr.start < n2
                        push!(nranges, nr.start:n2-1)
                    end
                    if r.start ≥ n2
                        push!(nranges, r)
                    elseif r.stop ≥ n2
                        push!(nranges, n2:r.stop)
                    end
                else
                    @assert i[2][5]=='>'
                    if nr.start > n2
                        push!(nranges, nr)
                    elseif nr.stop > n2
                        push!(nranges, n2+1:nr.stop)
                    end
                    if r.stop ≤ n2
                        push!(nranges, r)
                    elseif r.start ≤ n2
                        push!(nranges, r.start:n2)
                    end
                end
            end
        end
        # merge
        sort!(nranges)
        empty!(ranges)
        r1 = nranges[1]
        for r2 ∈ nranges[2:end]
            if r1.stop < r2.start-1
                push!(ranges, r1)
                r1 = r2
            else
                r1 = r1.start:max(r1.stop, r2.stop)
            end
        end
        push!(ranges, r1)
    end
    println("Part 2: ", sum(length, ranges))
end