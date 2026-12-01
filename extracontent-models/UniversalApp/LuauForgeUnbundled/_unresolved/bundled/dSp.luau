local module = require("@luauforge/bundled/dSq")
local module2 = require("@luauforge/bundled/dSr")

local headShape = require("@luauforge/bundled/dSs").Enums.HeadShape

local module3 = require("@luauforge/bundled/dSt")
local module4 = require("@luauforge/bundled/dSu")

local function getDefaultState()
	return { availableHeadShapes = {}, lastSelectedHeadShape = headShape.Default }
end

return module.createReducer({
	availableHeadShapes = {},
	lastSelectedHeadShape = headShape.Default
}, {
	[module3.name] = function(p2, p3)
		return module2.Dictionary.join(p2, { availableHeadShapes = p3.headShapes })
	end,
	[module4.name] = function(p2, p3)
		return module2.Dictionary.join(p2, { lastSelectedHeadShape = p3.headShape })
	end
})
