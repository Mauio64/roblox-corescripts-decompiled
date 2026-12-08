local module = require("@luauforge/bundled/gCJ")
local module2 = require("@luauforge/bundled/gCK")

local view = module2.View
local useTokens = module2.Hooks.useTokens

local function PioneerBackgroundFill(p2)
	local v5 = useTokens()

	local createElement = module.createElement
	local v7 = {
		tag = p2.usesThemeSurface and "bg-surface-0" or nil,
		Position = UDim2.fromOffset(-200, -200),
		Size = UDim2.new(1, 400, 1, 400),
		backgroundStyle = 0,
		ZIndex = 0,
		testId = 0
	}
	local v8 = if not p2.usesThemeSurface then v5.Color.Extended.Black.Black_100 else nil
	v7.backgroundStyle = v8

	v7.testId = p2.testId
	return createElement(view, v7)
end

return PioneerBackgroundFill
