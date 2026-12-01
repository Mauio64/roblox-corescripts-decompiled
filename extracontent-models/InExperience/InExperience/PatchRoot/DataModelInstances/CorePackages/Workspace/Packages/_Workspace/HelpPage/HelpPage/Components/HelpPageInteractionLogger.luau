local parent = script.Parent.Parent
local parent2 = parent.Parent
local React = require(parent2.React)
local RobloxAppHooks = require(parent2.RobloxAppHooks)
require(parent.Enums.InputTypesEnum)
local HelpPageTelemetry = require(parent.Telemetry.HelpPageTelemetry)
local useAbilities = require(parent.Hooks.useAbilities)

local function HelpPageInteractionLogger(p): nil
	local orientation = RobloxAppHooks.useDeviceOrientation()
	local v = useAbilities()
	local count = 0
	local count2 = 0

	if v ~= nil then
		for _, v2 in v do
			count += 1

			if v2.disabled == true then
				count2 += 1
			end
		end
	end

	React.useEffect(function()
		local v2 = {
			orientation = orientation,
			last_input_type = p.lastInputType,
			abilities_shown = count,
			abilities_unavailable_count = count2
		}

		HelpPageTelemetry.default:logHelpPageInteraction("Help_Interaction", v2)
	end, { orientation, p.lastInputType, count, count2 })

	return nil
end

return HelpPageInteractionLogger
