local module = require("@luauforge/bundled/dYY")

local screenSizeSelector = require("@luauforge/bundled/dYZ").screenSizeSelector
local getMiddleContentWidth = require("@luauforge/bundled/dYZ").getMiddleContentWidth

local useSelector = module.Hooks.RoactRodux.useSelector

return function(callback)
	local middleContentWidth = getMiddleContentWidth(useSelector(screenSizeSelector).X)
	return function()
		return callback(middleContentWidth)
	end
end
