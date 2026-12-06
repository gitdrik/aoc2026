function run()
open("06.txt") do f
    G = Dict{Int, Vector{Int}}()
    for l ∈ eachline(f)
        a, bs... = parse.(Int, split(l, r",|-"))
        a ∈ keys(G) ? push!(G[a], bs...) : G[a] = bs
        for b ∈ bs
            b ∈ keys(G) ? push!(G[b], a) : G[b] = [a]
        end
    end
    size = Int(sqrt(length(G)))
    corners = [a for a ∈ keys(G) if length(G[a])==2]
    edges = Set([a for a ∈ keys(G) if length(G[a])<=3])

    M = zeros(Int, size, size)
    seen = Set{Int}()
    M[1, 1] = corners[1]
    push!(seen, corners[1])
    M[1, 2] = G[corners[1]][1]
    push!(seen, G[corners[1]][1])
    M[2, 1] = G[corners[1]][2]
    push!(seen, G[corners[1]][2])
    for i ∈ 3:size
        r = setdiff(G[M[1, i-1]] ∩ edges, seen)
        c = setdiff(G[M[i-1, 1]] ∩ edges, seen)
        push!(seen, r[1])
        push!(seen, c[1])
        M[1, i] = r[1]
        M[i, 1] = c[1]
    end

    ID = [(0,0),(0,0),(0,0)]
    for r∈2:size, c∈2:size
        n = setdiff(G[M[r, c-1]] ∩ G[M[r-1, c]], seen)[1]
        push!(seen, n)
        M[r, c] = n
        n ∈ [1,2,3] && (ID[n]=(r, c))
    end
    println("Part 1: ", M[size÷2+1, size÷2+1])

    #The light with ID 1 goes at coordinates 47,30.
    #The light with ID 2 goes at coordinates 29,59.
    #The light with ID 3 goes at coordinates 56,35.
    #println(ID)
    #My id:s [(28, 5), (10, 34), (37, 10)]
    id = [(47,30),(29,59),(56,35)]
    
    #=  x = k * myx + m
    47 = k * 28 + m => m = 47 - 28k
    29 = k * 10 + m
    29 = 10k + 47 - 28k
    18k = 18
    k = 1
    m = 47 - 28 = 19
    
    y = k * myy + m
    30 = k * 5 + m => m = 30 - 5k
    59 = k * 34 + m
    59 = 34k + 30 - 5k
    29k = 29
    k = 1
    m = 30 - 5 = 25
    
    Also fits with third coordinate, all good. =#
    pos = findfirst(==(2026), M)
    println("Part 2: ", pos[1]+19,',',pos[2]+25)
end
end