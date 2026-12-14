local utils = require("src.utils")

local function main()
	local lines = io.lines("input/day01")

	-- count frequency of each container ID
	local frequencies = {}
	for id_str in lines do
		local id = tonumber(id_str)
		frequencies[id] = (frequencies[id] or 0) + 1
	end

	-- build a sorted list of (container ID, frequency)
	local entries = utils.table.entries(frequencies)
	utils.list.sort_by(entries, function(e)
		return e.value
	end)

	-- pick top 3
	local p1 = entries[#entries].key * entries[#entries - 1].key * entries[#entries - 2].key
	print("Part1:", p1)

	-- pick bottom 3
	local p2 = entries[1].key * entries[2].key * entries[3].key
	print("Part2:", p2)
end

main()
