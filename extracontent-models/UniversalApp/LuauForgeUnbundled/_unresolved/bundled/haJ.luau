require("@luauforge/bundled/eaN")
require("@luauforge/bundled/egP")
local module = require("@luauforge/bundled/eiH")
local module2 = require("@luauforge/bundled/eiJ")

local module3 = require("@luauforge/bundled/ekb")
local module4 = require("@luauforge/bundled/fRy")

return function(items, p2)
	return function(object)
		local rangeAndSliderValueForColor3s = {}

		for k, item in pairs(items) do
			local rangeAndSliderValueForColor3, v5 = module4.findRangeAndSliderValueForColor3(item, p2)
			module3(rangeAndSliderValueForColor3, k, v5, item)
			rangeAndSliderValueForColor3s[k] = rangeAndSliderValueForColor3
		end

		object:dispatch(module2(items))

		object:dispatch(module(rangeAndSliderValueForColor3s))
	end
end
