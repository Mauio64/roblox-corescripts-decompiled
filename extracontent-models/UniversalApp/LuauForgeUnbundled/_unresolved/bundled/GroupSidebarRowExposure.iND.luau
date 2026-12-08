local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iNh")
local viewportVisibilityImpressionsDetector = require("@luauforge/bundled/iNE").ViewportVisibilityImpressionsDetector
local groupSidebar = require("@luauforge/bundled/iMD").getGroupSidebar()

local function GroupSidebarRowExposure(p2)
	local v5 = module.useContext(groupSidebar.Context)
	assert(v5, "Community exposure requires its page provider")
	local v6 = groupSidebar.useAnalytics()
	local v7 = module2.useSignalState(v5.pageActive)
	local v8 = module.useMemo(function()
		return HttpService:GenerateGUID(false)
	end, { v5 })
	module.useEffect(function()
		return v5.registerRowImpression(p2.groupId, v8)
	end, { v5, p2.groupId, v8 })

	local v9 = module.useMemo(function()
		return { current = p2.row }
	end, { p2.row })
	local state, setState = module.useState(nil)
	local v10 = module.useCallback(function()
		if v5.pageActive(false) then
			setState(v8)
			v6.communityShown(p2.groupId, v8)
		end
	end, { v5, v6, p2.groupId, v8 })

	if v7 and state ~= v8 and p2.row then
		return module.createElement(viewportVisibilityImpressionsDetector, {
			targetRef = v9,
			onImpression = v10
		})
	end

	return nil
end

return GroupSidebarRowExposure
