function binary_word(op)
    (stack -> begin
        length(stack) < 2 && error("Stack underflow")

        b = pop!(stack)
        a = pop!(stack)
        push!(stack, op(a, b)...)
    end)
end

function unary_word(op)
    (stack -> begin
        length(stack) < 1 && error("Stack underflow")

        a = pop!(stack)
        push!(stack, op(a)...)
    end)
end

const DEFAULT_WORDS = Dict{String,Function}(
    "+" => binary_word((+)),
    "-" => binary_word((-)),
    "*" => binary_word((*)),
    "/" => binary_word(div),
    "dup" => unary_word(x -> [x, x]),
    "drop" => unary_word(x -> []),
    "swap" => binary_word((x, y) -> [y, x]),
    "over" => binary_word((x, y) -> [x, y, x])
)

function evaluate(instructions, stack=Int[], builtinwords=DEFAULT_WORDS, userdefinedwords=Dict{String,Vector{String}}())
    for instruction in instructions
        words = collect(split(lowercase(instruction)))

        while !isempty(words)
            word = popfirst!(words)

            if (int = tryparse(Int, word)) !== nothing
                push!(stack, int)
            elseif word == ":"
                isempty(words) && error("Missing word name")

                name = popfirst!(words)
                tryparse(Int, name) !== nothing && error("Invalid word name")

                innerwords = String[]
                while !isempty(words)
                    innerword = popfirst!(words)
                    innerword == ";" && break
                    push!(innerwords, get(userdefinedwords, innerword, [innerword])...)
                end

                userdefinedwords[name] = innerwords
            elseif (userdefinedword = get(userdefinedwords, word, nothing)) !== nothing
                push!(words, userdefinedword...)
            elseif (builtinword = get(builtinwords, word, nothing)) !== nothing
                builtinword(stack)
            else
                error("Unknown word: $word")
            end
        end
    end

    stack
end
