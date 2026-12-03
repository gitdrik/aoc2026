open("03.txt") do f
    M = stack(readlines(f))
    rows, cols = size(M)
    p1, p2 = 0, 0
    for r∈1:rows-1, c∈1:cols-1
        M[r,c] ≠ '#' && continue
        for size ∈ 1:min(rows-r, cols-c)
            for rot ∈ 0:min(c-1, rows-r-size)
                M[r+size, c-rot] ≠ '#' && continue
                M[r+rot, c+size] ≠ '#' && continue
                M[r+size+rot, c+size-rot] ≠ '#' && continue
                p1 += rot==0
                p2 += 1
            end
        end
    end
    println("Part 1: ", p1)
    println("Part 2: ", p2)
end