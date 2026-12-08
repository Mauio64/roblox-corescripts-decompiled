require("@luauforge/bundled/hrG")
local module = require("@luauforge/bundled/hrM")

local function useVisibleEntryPointSurface(p2)
	if module(p2) then
		return p2
	end

	return nil
end

return useVisibleEntryPointSurface
