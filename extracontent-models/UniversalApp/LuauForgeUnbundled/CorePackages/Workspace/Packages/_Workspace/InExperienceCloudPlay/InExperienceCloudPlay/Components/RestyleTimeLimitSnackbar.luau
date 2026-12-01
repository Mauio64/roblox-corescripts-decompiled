local React = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/Localization").Hooks.useLocalization
local TransientUIOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/TransientUIOverlay")
local getCloudClientService = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/getCloudClientService")
local useSecondsLeft = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Hooks/useSecondsLeft")
local useServiceProperty = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Hooks/useServiceProperty")
local FFlagLuaAppCloudClientRobloxRealityNameParam = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Flags/FFlagLuaAppCloudClientRobloxRealityNameParam")
local FStringLuaAppCloudClientRobloxRealityName = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Flags/FStringLuaAppCloudClientRobloxRealityName")

local function RestyleTimeLimitSnackbar(): nil
	local v5 = React.useMemo(getCloudClientService, {})
	local v6 = useServiceProperty(v5, "IsRobloxRealityEnvironment") == true
	local v7 = useServiceProperty(v5, "SessionTimeLimit")

	if not v6 then
		v5 = nil
	end

	if typeof(v7) ~= "number" then
		v7 = nil
	end

	local v9 = useSecondsLeft(v5, v7)

	local ref = React.useRef(false)
	local v10

	if FFlagLuaAppCloudClientRobloxRealityNameParam then
		v10 = useLocalization({
			title = {
				"Feature.CloudClient.Label.RobloxRealityEndingSoonV2",
				productName = FStringLuaAppCloudClientRobloxRealityName
			}
		})
	else
		v10 = useLocalization({
			title = "Feature.CloudClient.Label.RobloxRealityEndingSoon"
		})
	end

	local v11 = not (v9 == nil or not (v9 > 0)) and v9 <= 60
	React.useEffect(function()
		if v11 and not ref.current then
			ref.current = true
			TransientUIOverlay.displaySnackbar({ kind = "snackbar", title = v10.title }, 7)
		end
	end, { v11, v10.title })

	return nil
end

return RestyleTimeLimitSnackbar
