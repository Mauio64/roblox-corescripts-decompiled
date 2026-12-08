local module = require("@luauforge/bundled/hzL")
local module2 = require("@luauforge/bundled/hzM")

local function FavoritesSavedView()
	return module.createElement(module2.View, {
		tag = "size-full bg-surface-0",
		testId = "FavoritesSavedView"
	})
end

return module.memo(FavoritesSavedView)
