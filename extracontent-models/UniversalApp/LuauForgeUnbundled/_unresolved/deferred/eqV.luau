local module = require("@luauforge/deferred/eqD")
local module2 = require("@luauforge/deferred/eqW")
local shallowEqual = require("@luauforge/deferred/eqE").shallowEqual

local AnalyticsSetup = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/UserRelationshipModals/Analytics/AnalyticsSetup")
local module4 = require("@luauforge/deferred/eqX")

local module5 = require("@luauforge/deferred/eqZ")

return function(current)
	local v5 = module.useMemo(function()
		return AnalyticsSetup({ infoForAllEvents = {} }).fireAnalyticsEvent
	end, {})

	if module5 then
		local ref = module.useRef(current)

		if not shallowEqual(ref.current, current) then
			ref.current = current
		end

		current = ref.current
	end

	local function fn(p2, options)
		local v6 = { recommendationSessionId = module4.getPymkSessionId() }
		return v5(p2, module2.Dictionary.join(options or {}, current or {}, v6))
	end

	return module.useCallback(fn, { current, if module5 then v5 else nil })
end
