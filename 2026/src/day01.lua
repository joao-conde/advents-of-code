local utils = require("src.utils")

local function main()
	local input = io.lines("input/day01")

	-- count frequency of each container ID
	local frequencies = {}
	for id_str in input do
		local id = tonumber(id_str)
		frequencies[id] = (frequencies[id] or 0) + 1
	end

	-- build a sorted list of (container ID, frequency)
	local frequency_pairs = utils.table.entries(frequencies)
	utils.table.sort_by(frequency_pairs, function(e)
		return e.value
	end)

	-- pick top 3
	local frequencies_len = #frequency_pairs
	local p1 = frequency_pairs[frequencies_len].key
		* frequency_pairs[frequencies_len - 1].key
		* frequency_pairs[frequencies_len - 2].key
	print("Part1: " .. math.tointeger(p1))

	-- pick bottom 3
	local p2 = frequency_pairs[1].key * frequency_pairs[2].key * frequency_pairs[3].key
	print("Part2: " .. math.tointeger(p2))
end

main()
