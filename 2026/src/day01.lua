require("src.utils")

local function main()
	local input = io.read_to_string("input/day01")
	local lines = string.lines(input)

	-- count frequency of each container ID
	local frequencies = {}
	for id in lines do
		frequencies[id] = (frequencies[id] or 0) + 1
	end

	-- build a sorted list of (container ID, frequency)
	local frequency_pairs = table.key_value_pairs(frequencies)
	table.sort_by(frequency_pairs, function(e)
		return e[2]
	end)

	-- pick top 3
	local frequencies_len = #frequency_pairs
	local p1 = frequency_pairs[frequencies_len][1]
		* frequency_pairs[frequencies_len - 1][1]
		* frequency_pairs[frequencies_len - 2][1]
	print("Part1: " .. p1)

	-- pick bottom 3
	local p2 = frequency_pairs[1][1] * frequency_pairs[2][1] * frequency_pairs[3][1]
	print("Part2: " .. p2)
end

main()
