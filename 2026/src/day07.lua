local function locate(instructions, position)
	local location = instructions[position]
	if location.x and location.y then
		return location.x, location.y
	elseif location.dx and location.dy then
		local fx, fy = locate(instructions, location.src)
		local x = fx + location.dx
		local y = fy + location.dy
		instructions[position] = { x = x, y = y }
		return x, y
	elseif location.from and location.to then
		local fx, fy = locate(instructions, location.from)
		local tx, ty = locate(instructions, location.to)
		local x = (fx + tx) // 2
		local y = (fy + ty) // 2
		instructions[position] = { x = x, y = y }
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

		local dst, dx, dy, src = string.match(line, "(%u+) is ([+-]%d+),([%+%-]%d+) from (%u+)")
		if dst then
			instructions[dst] = { dx = math.tointeger(dx), dy = math.tointeger(dy), src = src }
		end

		local middle, from, to = string.match(line, "(%u+) is between (%u+) and (%u+)")
		if middle then
			instructions[middle] = { from = from, to = to }
		end
	end

	local x, y = locate(instructions, "SHOVEL")
	print("Part1:", x .. "," .. y)

	-- TODO: part two needs an actual linear equation solver
	-- using Gauss-Jordan elimination
	-- it can then be used for part one too
end

main()
