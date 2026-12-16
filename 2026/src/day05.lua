local utils = require("src.utils")

local MAX_DISPLAY = 9999

local function build_microwave(display)
	local self = {
		display = display or 0,
	}

	function self.append(a)
		self.display = self.display * 10 + a
	end

	function self.multiply(a)
		self.display = self.display * a
	end

	function self.divide(a)
		self.display = self.display // a
	end

	function self.replace(a, b)
		local new_display = string.gsub(tostring(self.display), a, b)
		self.display = tonumber(new_display)
	end

	function self.oct()
		local new_display = string.format("%o", self.display)
		self.display = tonumber(new_display)
	end

	function self.bksp()
		self.display = self.display // 10
	end

	function self.push_button(button)
		if button.op == "append" then
			self.append(button.value)
		elseif button.op == "multiply" then
			self.multiply(button.value)
		elseif button.op == "divide" then
			self.divide(button.value)
		elseif button.op == "replace" then
			self.replace(button.first, button.second)
		elseif button.op == "oct" then
			self.oct()
		elseif button.op == "bksp" then
			self.bksp()
		end
	end

	return self
end

local function build_button(str)
	if str == "[oct]" then
		return { op = "oct" }
	end

	if str == "[bksp]" then
		return { op = "bksp" }
	end

	local append = string.match(str, "%[(%d+)%]")
	if append then
		return { op = "append", value = math.tointeger(append) }
	end

	local multiply = string.match(str, "%[%*(%d+)%]")
	if multiply then
		return { op = "multiply", value = math.tointeger(multiply) }
	end

	local divide = string.match(str, "%[%/(%d+)%]")
	if divide then
		return { op = "divide", value = math.tointeger(divide) }
	end

	local first, second = string.match(str, "%[(%d+)->(%d+)%]")
	return { op = "replace", first = math.tointeger(first), second = math.tointeger(second) }
end

local function dfs(state)
	if state.prune_branch_fn(state) then
		return state.displays
	end

	for _, button in ipairs(state.buttons) do
		local next_microwave = build_microwave(state.microwave.display)
		next_microwave.push_button(button)

		-- this limit is safe for part one too since with 3 button
		-- presses you can't go over 4 digits
		if next_microwave.display <= MAX_DISPLAY then
			dfs({
				buttons = state.buttons,
				microwave = next_microwave,
				pressed = state.pressed + 1,
				displays = state.displays,
				prune_branch_fn = state.prune_branch_fn,
			})
		end
	end

	return state.displays
end

local function solve(buttons, prune_branch_fn)
	local initial_state = {
		buttons = buttons,
		microwave = build_microwave(),
		pressed = 0,
		displays = {},
		prune_branch_fn = prune_branch_fn,
	}
	local displays = dfs(initial_state)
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

	local p1 = solve(buttons, function(state)
		state.displays[state.microwave.display] = true
		if state.pressed == 3 then
			return true
		end
		return false
	end)
	print("Part1:", p1)

	local p2 = solve(buttons, function(state)
		if state.displays[state.microwave.display] then
			return true
		end
		state.displays[state.microwave.display] = true
		return false
	end)
	print("Part2:", p2)
end

main()
