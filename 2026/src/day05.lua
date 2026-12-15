local utils = require("src.utils")

local function build_microwave()
	local self = {
		display = 0,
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
		self.display = tonumber(string.gsub(tostring(self.display), a, b))
	end

	function self.oct()
		self.display = tonumber(string.format("%o", self.display))
	end

	function self.bksp()
		self.display = self.display // 10
	end

	return self
end

local function main()
	local microwave = build_microwave()
end

main()
