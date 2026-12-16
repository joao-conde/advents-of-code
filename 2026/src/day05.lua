local utils = require("src.utils")

local MAX_DISPLAY = 9999

local function build_button(str)
	if str == "[oct]" then
		return function(display)
			local new_display = string.format("%o", display)
			return tonumber(new_display)
		end
	end

	if str == "[bksp]" then
		return function(display)
			return display // 10
		end
	end

	local append = string.match(str, "%[(%d+)%]")
	if append then
		local value = math.tointeger(append)
		return function(display)
			return display * 10 + value
		end
	end

	local multiply = string.match(str, "%[%*(%d+)%]")
	if multiply then
		local value = math.tointeger(multiply)
		return function(display)
			return display * value
		end
	end

	local divide = string.match(str, "%[%/(%d+)%]")
	if divide then
		local value = math.tointeger(divide)
		return function(display)
			return display // value
		end
	end

	local first, second = string.match(str, "%[(%d+)->(%d+)%]")
	if first and second then
		return function(display)
			local new_display = string.gsub(tostring(display), first, second)
			return tonumber(new_display)
		end
	end

	error("unknown button:" .. str, 1)
end

local function bfs(buttons, max_presses)
	local queue_head = 1
	local queue = { { display = 0, presses = 0 } }
	local displays = {}

	while queue_head <= #queue do
		local cur = queue[queue_head]
		queue_head = queue_head + 1

		for _, button in ipairs(buttons) do
			local next_display = button(cur.display)
			local next_presses = cur.presses + 1

			if not displays[next_display] and next_presses <= max_presses and next_display <= MAX_DISPLAY then
				displays[next_display] = true
				table.insert(queue, { display = next_display, presses = next_presses })
			end
		end
	end

	return displays
end

local function solve(buttons, max_presses)
	local displays = bfs(buttons, max_presses)
	local keys = utils.table.keys(displays)
	local sum = utils.list.sum(keys)
	return sum
end

local function main()
	local input = utils.io.read_to_string("input/day05")

	local buttons = {}
	for button_str in utils.string.split(input) do
		local button = build_button(button_str)
		table.insert(buttons, button)
	end

	local p1 = solve(buttons, 3)
	print("Part1:", p1)

	local p2 = solve(buttons, math.huge)
	print("Part2:", p2)
end

main()
