io.read_to_string = function(file_name)
	local file = io.open(file_name, "r")
	if file == nil then
		error("file not found: " .. file_name)
	end

	local contents = file:read("a")
	io.close(file)

	return tostring(contents)
end

string.chars = function(str)
	return string.gmatch(str, ".")
end

string.get = function(str, i)
	return string.sub(str, i, i)
end

string.lines = function(str)
	return string.gmatch(str, "([^\n]+)")
end

string.slice = function(str, i, j)
	return string.sub(str, i, j)
end

table.find_key = function(t, value)
	for k, v in ipairs(t) do
		if v == value then
			return k
		end
	end
end

table.find_value = function(t, key)
	for k, v in ipairs(t) do
		if k == key then
			return v
		end
	end
end

table.from_iter = function(iter)
	local t = {}
	for x in iter do
		table.insert(t, x)
	end
	return t
end

table.key_value_pairs = function(t)
	local key_value_pairs = {}
	for k, v in pairs(t) do
		table.insert(key_value_pairs, { k, v })
	end
	return key_value_pairs
end

table.print = function(t)
	for k, v in pairs(t) do
		print(tostring(k), ", ", tostring(v))
	end
end

table.remove_value = function(t, value)
	for k, v in ipairs(t) do
		if v == value then
			return table.remove(t, k)
		end
	end
end

table.sort_by = function(t, selector)
	table.sort(t, function(a, b)
		if selector(a) < selector(b) then
			return true
		else
			return false
		end
	end)
end

table.to_string = function(t)
	local str = ""
	for _, v in ipairs(t) do
		str = str .. v
	end
	return str
end
