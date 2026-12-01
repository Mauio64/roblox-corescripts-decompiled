local UserInputService = game:GetService("UserInputService")

local module = require("@luauforge/bundled/imT")
local module2 = require("@luauforge/bundled/imZ")

local function useHideMouseCursorEffect()
	local v5 = module2.useLastInput() == module2.Input.Pointer
	module.useEffect(function()
		UserInputService.MouseIconEnabled = v5
	end, { v5 })
end

return useHideMouseCursorEffect
