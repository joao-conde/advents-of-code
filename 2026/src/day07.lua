local function solve(instructions, goal)
    -- known location
    local location = instructions[goal]
    if location.x and location.y then
        return location.x, location.y
    elseif location.dx and location.dy then
        local fx, fy = solve(instructions, location.src)

        local x = fx + location.dx
        local y = fy + location.dy
        instructions[goal] = { x = x, y = y }

        return x, y
    elseif location.from and location.to then
        local fx, fy = solve(instructions, location.from)
        local tx, ty = solve(instructions, location.to)

        local dx = (tx - fx) // 2
        local dy = (ty - fy) // 2

        local x = fx + dx
        local y = fy + dy
        instructions[goal] = { x = x, y = y }

        return x, y
    end
end

local function main()
    local lines = io.lines("input/day07")

    local instructions = {}
    for line in lines do
        local location, x, y = string.match(line, "(%u+) is at (%d+),(%d+)")
        if location then
            instructions[location] = { x = math.tointeger(x), y = math.tointeger(y) }
        end

        local dst, dx, dy, src = string.match(line, "(%u+) is ([%+%-]%d+),([%+%-]%d+) from (%u+)")
        if dst then
            instructions[dst] = { dx = math.tointeger(dx), dy = math.tointeger(dy), src = src }
        end

        local location, from, to = string.match(line, "(%u+) is between (%u+) and (%u+)")
        if location then
            instructions[location] = { op = "between", from = from, to = to }
        end
    end

    local x, y = solve(instructions, "SHOVEL")
    print("Part1:", x .. "," .. y)
end

main()
