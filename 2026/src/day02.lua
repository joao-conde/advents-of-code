local utils = require("src.utils")

local COLORS = { "r", "o", "y", "g", "b", "v" }
local COLORS_IDX = utils.table.invert(COLORS)

local function compute_distance(waypoint1, waypoint2)
	return (COLORS_IDX[waypoint2] - COLORS_IDX[waypoint1] - 1) % #COLORS + 1
end

local function execute(route)
	local total_distance = 0
	local cur = COLORS[1]

	for next_waypoint in utils.str.chars(route) do
		total_distance = total_distance + compute_distance(cur, next_waypoint)
		cur = next_waypoint
	end

	return total_distance
end

local function rearrange(route)
	local rank = { r = 1, v = 2, b = 3, g = 4, y = 5, o = 6 }
	local colors = utils.table.collect(utils.str.chars(route))
	utils.table.sort_by(colors, function(instruction)
		return rank[instruction]
	end)
	return table.concat(colors)
end

local function main()
	local input = utils.io.read_to_string("input/day02")

	local p1 = execute(input)
	print("Part1:", p1)

	local p2 = execute(rearrange(input))
	print("Part2:", p2)
end

main()
