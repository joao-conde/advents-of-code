io.read_to_string = function(file_name)
	local file = io.open(file_name, "r")
	if file == nil then
		error("file not found: " .. file_name)
	end

	local contents = file:read("a")
	io.close(file)

	return tostring(contents)
end

string.lines = function(str)
	return string.gmatch(str, "([^\n]+)")
end

table.pairs_table = function(t)
	local key_value_pairs = {}
	for k, v in pairs(t) do
		table.insert(key_value_pairs, { k, v })
	end
	return key_value_pairs
end

table.print = function(t)
	for k, v in pairs(t) do
		print(tostring(k) .. ", " .. tostring(v))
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
