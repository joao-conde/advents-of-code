local utils = require("src.utils")

local PATTERN = { "r", "o", "y", "g", "b", "v" }

local function compute_distance(waypoint1, waypoint2)
	local i = utils.find_key(PATTERN, waypoint1)
	local distance = 0

	repeat
		distance = distance + 1
		i = i % #PATTERN + 1
	until PATTERN[i] == waypoint2

	return distance
end

local function execute(program)
	local total_distance = 0
	local cur = PATTERN[1]

	for next_waypoint in utils.chars(program) do
		total_distance = total_distance + compute_distance(cur, next_waypoint)
		cur = next_waypoint
	end

	return total_distance
end

local function rearrange(program)
	local rearranged = {}
	local pattern_i = 0
	local instructions = utils.from_iter(utils.chars(program))

	while #instructions > 0 do
		local pattern_jump = #PATTERN

		local instruction
		repeat
			instruction = utils.remove_value(instructions, PATTERN[(pattern_i + pattern_jump) % #PATTERN + 1])
			pattern_jump = pattern_jump - 1
		until instruction ~= nil

		table.insert(rearranged, instruction)
	end

	return utils.to_string(rearranged)
end

local function main()
	local input = utils.read_to_string("input/day02")

	local p1 = execute(input)
	print("Part1: " .. p1)

	local p2 = execute(rearrange(input))
	print("Part2: " .. p2)
end

main()
