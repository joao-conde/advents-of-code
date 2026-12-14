local utils = {
	io = {},
	iter = {},
	str = {},
	table = {},
}

function utils.io.read_to_string(file_path)
	local file, open_err = io.open(file_path, "r")
	if not file then
		error(open_err, 2)
	end

	local contents, read_err = file:read("a")
	file:close()

	if not contents then
		error(read_err, 2)
	end

	return contents
end

function utils.iter.enumerate(iterator_fn, state, control)
	local i = 0

	local function step(...)
		control = ...
		if control == nil then
			return nil
		end
		i = i + 1
		return i, ...
	end

	return function()
		return step(iterator_fn(state, control))
	end
end

function utils.str.at(str, i)
	if i <= 0 or i > #str then
		return nil
	end
	return string.sub(str, i, i)
end

function utils.str.chars(str)
	return string.gmatch(str, ".")
end

function utils.table.collect(iterator_fn, state, control)
	local t = {}
	for x in iterator_fn, state, control do
		table.insert(t, x)
	end
	return t
end

function utils.table.entries(t)
	local entries = {}
	for k, v in pairs(t) do
		table.insert(entries, { key = k, value = v })
	end
	return entries
end

function utils.table.dump(x, indent)
	indent = indent or ""
	if type(x) ~= "table" then
		print(indent .. tostring(x))
		return
	end
	for k, v in pairs(x) do
		if type(v) == "table" then
			print(indent .. tostring(k) .. ":")
			utils.table.dump(v, indent .. "  ")
		else
			print(indent .. tostring(k) .. " = " .. tostring(v))
		end
	end
end

function utils.table.index_of(list, value)
	for k, v in ipairs(list) do
		if v == value then
			return k
		end
	end
	return nil
end

function utils.table.invert(list)
	local inverted = {}
	for i, v in ipairs(list) do
		inverted[v] = i
	end
	return inverted
end

function utils.table.remove_value(list, value)
	for k, v in ipairs(list) do
		if v == value then
			return table.remove(list, k)
		end
	end
	return nil
end

function utils.table.sort_by(list, key)
	local sorted = {}
	for i, v in ipairs(list) do
		sorted[i] = {
			index = i,
			key = key(v),
			value = v,
		}
	end

	table.sort(sorted, function(a, b)
		if a.key ~= b.key then
			return a.key < b.key
		else
			return a.index < b.index
		end
	end)

	for i, v in ipairs(sorted) do
		list[i] = v.value
	end
end

return utils
