require("@luauforge/deferred/hjs")
local module = require("@luauforge/deferred/hjy")

local function useVisibleEntryPointSurface(p2)
	if module(p2) then
		return p2
	end

	return nil
end

return useVisibleEntryPointSurface
