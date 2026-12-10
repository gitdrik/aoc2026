open("08.txt") do f
    seed = split(readline(f))[2]
    start = parse(Int, split(readline(f))[3])
    len = parse(Int, split(readline(f))[3])

    function pwd(seed, start, len)
        # Iterations needed to create end of string
        # (8 + (i*i+i)/2 ≥ stop =>
        # i*i + i - (2*stop - 16) + 0
        # example first reduction of part 2: i = 14142136
        i = 0
        rev = false
        start += 100000000000000
        while true
            i = round(Int, sqrt(1/4 + 2*(start+len-1) - 16))
            endofstring = 8+(i*i+i)÷2
            start ≤ endofstring - i && break
            start = i + endofstring - start - len + 1
            rev = !rev
        end
        for j ∈ 1:i
            seed = seed * reverse(seed[j:2j-1])
        end
        rev && return reverse(seed[start:start+len-1])
        return seed[start:start+len-1]
    end

    println("Part 1: ", pwd(seed, start, len))
    println("Part 2: ", pwd(seed, start+100000000000000, len))
end
