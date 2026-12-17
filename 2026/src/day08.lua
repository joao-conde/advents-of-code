local utils = require("src.utils")

local function compute_password(seed, start, length)
	local password = seed

	local seen = {}
	local step = 1
	while #password < start + length do
		local sequence = string.sub(password, step, 2 * step - 1)
		local rev = string.reverse(sequence)
		password = password .. rev
		step = step + 1

		if seen[rev] then
			print("seen", rev)
			return rev
		end
		seen[rev] = true
	end

	return string.sub(password, start, start + length - 1)
end

local function main()
	local input = utils.io.read_to_string("input/day08")

	local seed = string.match(input, "Seed: (%w+)")
	local start = string.match(input, "Password start: (%d+)")
	local length = string.match(input, "Password length: (%d+)")

	local p1 = compute_password(seed, start, length)
	print("Part1", p1)

	-- p2 have to find repetition of something earlier and infer solution
	-- neither password nor sequence are repeating tho
end

main()
