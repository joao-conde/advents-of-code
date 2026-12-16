local utils = require("src.utils")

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

local function try_buttons(microwave, buttons, pressed, displays)
	displays[microwave.display] = true
	if pressed == 3 then
		return displays
	end

	for _, button in ipairs(buttons) do
		local next_microwave = build_microwave(microwave.display)
		next_microwave.push_button(button)

		try_buttons(next_microwave, buttons, pressed + 1, displays)
	end

	return displays
end

local function try_buttons2(microwave, buttons, pressed, displays)
	if displays[microwave.display] then
		return displays
	end

	displays[microwave.display] = true

	for _, button in ipairs(buttons) do
		local next_microwave = build_microwave(microwave.display)
		next_microwave.push_button(button)

		if next_microwave.display <= 9999 then
			try_buttons2(next_microwave, buttons, pressed + 1, displays)
		end
	end

	return displays
end

local function main()
	local input = utils.io.read_to_string("input/day05")

	local buttons = {}
	for button_str in utils.string.split(input) do
		local button = build_button(button_str)
		table.insert(buttons, button)
	end

	local displays = try_buttons(build_microwave(), buttons, 0, {})
	local keys = utils.table.keys(displays)
	local p1 = utils.list.sum(keys)
	print("Part1:", p1)

	local displays = try_buttons2(build_microwave(), buttons, 0, {})
	local keys = utils.table.keys(displays)
	local p2 = utils.list.sum(keys)
	print("Part2:", p2)
end

main()
