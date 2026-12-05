using Random
open("05.txt") do f
    buttons = split(readline(f))
    function press(value)
        #[1->9] [*5] [/3] [2] [0->8] [*7] [bksp] [oct] [9]
        button = rand(buttons)
        if button=="[1->9]"
            return parse(Int, replace(string(value), '1'=>'9'))
        elseif button=="[*5]"
            return value * 5
        elseif button=="[/3]"
            return value ÷ 3
        elseif button=="[2]"
            return value * 10 + 2
        elseif button=="[0->8]"
            return parse(Int, replace(string(value), '0'=>'8'))
        elseif button=="[*7]"
            return value * 7
        elseif button=="[bksp]"
            return value ÷ 10
        elseif button=="[oct]"
            return parse(Int, string(value, base=8))
        elseif button=="[9]"
            return value*10 + 9
        end
        @assert false
    end

    nums = Set{Int}()
    for _ ∈ 1:10000
        push!(nums, press(press(press(0))))
    end
    println("Part 1: ", sum(nums))

    nums = Set(0)
    for _ ∈ 1:1000000      
        v = press(rand(nums))
        v > 9999 && continue
        push!(nums, v)
    end
    println("Part 2: ", sum(nums))
end