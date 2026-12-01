local module = require("@luauforge/bundled/fOx")

local module2 = require("@luauforge/bundled/fOy")
require("@luauforge/bundled/fOs")
local module3 = require("@luauforge/bundled/fOz")

local module4 = require("@luauforge/bundled/fOA")
local module5 = require("@luauforge/bundled/fOB")

local v5 = nil

local function RobloxRealitySurveySheet(props)
	local endReason = props.endReason
	local context = props.context
	local logSessionEnd = props.logSessionEnd or function(p2, p3)
		module3(p2, p3)
	end
	local onClose = props.onClose

	module.useEffect(function()
		logSessionEnd(endReason, context)
	end, {})

	local v6 = module.useCallback(function()
		onClose()
	end, { onClose })

	if v5 == nil then
		v5 = require("@luauforge/bundled/fOC")
	end

	local createElement = module.createElement
	local v7 = v5

	local v9 = if module2 then module4.DevDoNotPushToProd else module4.RobloxRealitySessionEnded
	return createElement(v7, {
		eventType = v9,
		preset = module5.NoInviteModal,
		onClose = v6
	})
end

return RobloxRealitySurveySheet
