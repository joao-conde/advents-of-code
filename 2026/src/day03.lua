local utils = require("src.utils")

local function rotate_vector(vx, vy)
	return vy, -vx
end

local function count_squares(grid, si, sj)
	local aligned = 0
	local rotated = 0

	for i, row in pairs(grid) do
		for j, _ in pairs(row) do
			-- only sides going right, and level or down
			-- so each square counts once
			if i >= si and j > sj then
				local vi, vj = rotate_vector(i - si, j - sj)

				local bot_left = grid[si + vi] and grid[si + vi][sj + vj]
				local bot_right = grid[i + vi] and grid[i + vi][j + vj]

				if bot_left and bot_right then
					if i == si then
						aligned = aligned + 1
					else
						rotated = rotated + 1
					end
				end
			end
		end
	end

	return aligned, rotated
end

local function main()
	local lines = io.lines("input/day03")

	-- parse input as a map with two dimensional grid
	local grid = {}
	for i, line in utils.iter.enumerate(lines) do
		for j, char in utils.iter.enumerate(utils.string.chars(line)) do
			if char == "#" then
				grid[i] = grid[i] or {}
				grid[i][j] = true
			end
		end
	end

	local p1, p2 = 0, 0
	for i, row in pairs(grid) do
		for j, _ in pairs(row) do
			local aligned, rotated = count_squares(grid, i, j)
			p1 = p1 + aligned
			p2 = p2 + aligned + rotated
		end
	end

	print("Part1:", p1)
	print("Part2:", p2)
end

main()
