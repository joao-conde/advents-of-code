local utils = {}

function utils.chars(str)
	return string.gmatch(str, ".")
end

function utils.read_to_string(file_name)
	local file = io.open(file_name, "r")
	if file == nil then
		error("file not found: " .. file_name)
	end

	local contents = file:read("a")
	io.close(file)

	return tostring(contents)
end

function utils.get(str, i)
	return string.sub(str, i, i)
end

function utils.lines(str)
	return string.gmatch(str, "([^\n]+)")
end

function utils.slice(str, i, j)
	return string.sub(str, i, j)
end

function utils.find_key(t, value)
	for k, v in ipairs(t) do
		if v == value then
			return k
		end
	end
end

function utils.find_value(t, key)
	for k, v in ipairs(t) do
		if k == key then
			return v
		end
	end
end

function utils.from_iter(iter)
	local t = {}
	for x in iter do
		table.insert(t, x)
	end
	return t
end

function utils.enumerated(iterator)
	local i = 0
	return function()
		local next = iterator()
		if next == nil then
			return nil
		end

		i = i + 1
		return i, next
	end
end

function utils.key_value_pairs(t)
	local key_value_pairs = {}
	for k, v in pairs(t) do
		table.insert(key_value_pairs, { k, v })
	end
	return key_value_pairs
end

function utils.print(t)
	for k, v in pairs(t) do
		print(tostring(k), ", ", tostring(v))
	end
end

function utils.remove_value(t, value)
	for k, v in ipairs(t) do
		if v == value then
			return table.remove(t, k)
		end
	end
end

function utils.sort_by(t, selector)
	table.sort(t, function(a, b)
		return selector(a) < selector(b)
	end)
end

function utils.to_string(t)
	local str = ""
	for _, v in ipairs(t) do
		str = str .. v
	end
	return str
end

return utils
