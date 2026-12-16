local utils = {
	io = {},
	iter = {},
	list = {},
	string = {},
	table = {},
}

-- TODO: remove at the end
function utils.io.dump(x, indent)
	indent = indent or ""
	if type(x) ~= "table" then
		print(indent .. tostring(x))
		return
	end
	for k, v in pairs(x) do
		if type(v) == "table" then
			print(indent .. tostring(k) .. ":")
			utils.io.dump(v, indent .. "  ")
		else
			print(indent .. tostring(k) .. " = " .. tostring(v))
		end
	end
end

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

function utils.iter.collect(iterator_fn, state, control)
	local list = {}
	for value in iterator_fn, state, control do
		table.insert(list, value)
	end
	return list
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

function utils.list.invert(list)
	local inverted = {}
	for i, v in ipairs(list) do
		inverted[v] = i
	end
	return inverted
end

function utils.list.sort_by(list, key_fn)
	local decorated = {}
	for i, v in ipairs(list) do
		decorated[i] = {
			index = i,
			key = key_fn(v),
			value = v,
		}
	end

	table.sort(decorated, function(a, b)
		if a.key ~= b.key then
			return a.key < b.key
		else
			return a.index < b.index
		end
	end)

	for i, v in ipairs(decorated) do
		list[i] = v.value
	end
end

function utils.list.sum(list)
	local sum = 0
	for _, v in ipairs(list) do
		sum = sum + v
	end
	return sum
end

function utils.string.chars(str)
	return string.gmatch(str, ".")
end

function utils.string.split(str, sep)
	if sep then
		return string.gmatch(str, "[^" .. sep .. "]")
	else
		return string.gmatch(str, "%S+")
	end
end

function utils.table.entries(t)
	local entries = {}
	for k, v in pairs(t) do
		table.insert(entries, { key = k, value = v })
	end
	return entries
end

function utils.table.keys(t)
	local keys = {}
	for k, _ in pairs(t) do
		table.insert(keys, k)
	end
	return keys
end

return utils
