using Random
open("05.txt") do f
    buttons = split(readline(f))
    function press(button, value)
        #[1->9] [*5] [/3] [2] [0->8] [*7] [bksp] [oct] [9]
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
        else
            @assert false
        end
    end

    nums = Set{Int}()
    for a∈buttons, b∈buttons, c∈buttons
        value = press(a, 0)
        value = press(b, value)
        value = press(c, value)
        push!(nums, value)
    end
    println("Part 1: ", sum(nums))

    nums = Set(0)
    for _ ∈ 1:1000000      
        v = press(rand(buttons), rand(nums))
        v ∈ nums && continue
        v > 9999 && continue
        push!(nums, v)
    end
    println("Part 2: ", sum(nums))
end
            