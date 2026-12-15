local utils = require("src.utils")

local COLORS = { "r", "o", "y", "g", "b", "v" }
local COLORS_IDX = utils.list.invert(COLORS)
local COLORS_RANK = { r = 1, v = 2, b = 3, g = 4, y = 5, o = 6 }

local function compute_distance(from, to)
	return (COLORS_IDX[to] - COLORS_IDX[from] - 1) % #COLORS + 1
end

local function execute(route)
	local total_distance = 0
	local prev = COLORS[1]

	for color in utils.string.chars(route) do
		total_distance = total_distance + compute_distance(prev, color)
		prev = color
	end

	return total_distance
end

local function rearrange(route)
	local colors = utils.iter.collect(utils.string.chars(route))
	utils.list.sort_by(colors, function(color)
		return COLORS_RANK[color]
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
