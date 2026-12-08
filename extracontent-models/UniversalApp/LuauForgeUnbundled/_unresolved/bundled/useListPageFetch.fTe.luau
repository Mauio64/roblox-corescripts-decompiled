local module = require("@luauforge/bundled/fST")
local module2 = require("@luauforge/bundled/fSV")

local module3 = require("@luauforge/bundled/fSW")
local module4 = require("@luauforge/bundled/fSZ")

local sduiLoadTimer = module2.SduiLoadTimer

local function useListPageFetch(p2, p3, p4, p5)
	local v5 = module.useMemo(function()
		if p5 == nil then
			return nil
		end

		local loadTimer = sduiLoadTimer.createLoadTimer(module3.SurfaceKey)
		loadTimer.start("mount")
		return loadTimer
	end, { p5 })

	local ref = module.useRef(true)
	module.useEffect(function()
		if v5 then
			module4(p2, p3, p4, v5, { includeNavigation = ref.current })
			ref.current = false
		end
	end, { p2, p3, p4, v5 })

	return v5
end

return useListPageFetch
