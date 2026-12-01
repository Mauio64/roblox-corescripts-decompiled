local module = require("@luauforge/bundled/dQR")

local screenSizeSelector = require("@luauforge/bundled/dQS").screenSizeSelector
local getMiddleContentWidth = require("@luauforge/bundled/dQS").getMiddleContentWidth

local useSelector = module.Hooks.RoactRodux.useSelector

return function(callback)
	local middleContentWidth = getMiddleContentWidth(useSelector(screenSizeSelector).X)
	return function()
		return callback(middleContentWidth)
	end
end
