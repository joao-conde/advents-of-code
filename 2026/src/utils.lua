local utils = {
	io = {},
	iter = {},
	str = {},
	table = {},
}

function utils.str.chars(str)
	return string.gmatch(str, ".")
end

function utils.io.read_to_string(file_path)
	local file, open_err = io.open(file_path, "r")
	if open_err then
		error(open_err, 2)
	end

	local contents, read_err = file:read("a")
	file:close()

	if read_err then
		error(read_err, 2)
	end

	return tostring(contents)
end

function utils.str.at(str, i)
	if i <= 0 or i > #str then
		return nil
	end
	return string.sub(str, i, i)
end

function utils.str.lines(str)
	return string.gmatch(str, "([^\n]+)")
end

function utils.table.index_of(list, value)
	for k, v in ipairs(list) do
		if v == value then
			return k
		end
	end
	return nil
end

function utils.table.collect(iterator_fn)
	local t = {}
	for x in iterator_fn do
		table.insert(t, x)
	end
	return t
end

function utils.iter.enumerate(iterator_fn, state, control)
	local i = 0
	return function()
		local next = iterator_fn(state, control)
		if next == nil then
			return nil
		end

		i = i + 1
		return i, next
	end
end

function utils.table.entries(t)
	local entries = {}
	for k, v in pairs(t) do
		table.insert(entries, { key = k, value = v })
	end
	return entries
end

function utils.table.dump(t)
	for k, v in pairs(t) do
		print(tostring(k), ", ", tostring(v))
	end
end

function utils.table.remove_value(list, value)
	for k, v in ipairs(list) do
		if v == value then
			return table.remove(list, k)
		end
	end
	return nil
end

function utils.table.sort_by(t, key)
	table.sort(t, function(a, b)
		return key(a) < key(b)
	end)
end

return utils
