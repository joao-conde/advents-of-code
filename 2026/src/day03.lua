local utils = require("src.utils")

local function rotate_vector(vx, vy)
	return vy, -vx
end

local function count_squares(map, si, sj)
	local aligned = 0
	local rotated = 0

	for i = si, map.height do
		for j = sj + 1, map.width do
			if map.grid[i] and map.grid[i][j] then
				-- candidate pair of top square side points
				local top_left = { si, sj }
				local top_right = { i, j }

				-- calculate distance vector and rotate it downwards
				local vi, vj = rotate_vector(i - si, j - sj)

				-- compute bottom points
				local bot_left = { si + vi, sj + vj }
				local bot_right = { i + vi, j + vj }

				-- all must be trees
				local all_trees = utils.table.all({
					top_left,
					top_right,
					bot_left,
					bot_right,
				}, function(point)
					local i, j = point[1], point[2]
					return map.grid[i] and map.grid[i][j]
				end)

				if all_trees then
					-- if any direction component is 0 the square
					-- is not rotated
					if vi == 0 or vj == 0 then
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
	-- and recorded dimensions
	local width, height, grid = 0, 0, {}
	for i, line in utils.iter.enumerate(lines) do
		height = i
		for j, char in utils.iter.enumerate(utils.str.chars(line)) do
			width = j
			if char == "#" then
				grid[i] = grid[i] or {}
				grid[i][j] = true
			end
		end
	end
	local map = { width = width, height = height, grid = grid }

	local p1, p2 = 0, 0
	for i = 1, map.height do
		for j = 1, map.width do
			if map.grid[i] and map.grid[i][j] then
				local aligned, rotated = count_squares(map, i, j)
				p1 = p1 + aligned
				p2 = p2 + aligned + rotated
			end
		end
	end
	print("Part1:", p1)
	print("Part2:", p2)
end

main()
