local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local parent = InExperienceCloudPlay.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local TransientUIOverlay = require(parent.TransientUIOverlay)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local useSecondsLeft = require(InExperienceCloudPlay.Hooks.useSecondsLeft)
local useServiceProperty = require(InExperienceCloudPlay.Hooks.useServiceProperty)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local function RestyleTimeLimitSnackbar(): nil
	local v = React.useMemo(getCloudClientService, {})
	local v2 = useServiceProperty(v, "IsRobloxRealityEnvironment") == true
	local v3 = useServiceProperty(v, "SessionTimeLimit")

	if not v2 then
		v = nil
	end

	if typeof(v3) ~= "number" then
		v3 = nil
	end

	local v4 = useSecondsLeft(v, v3)

	local ref = React.useRef(false)
	local v5

	if FFlagLuaAppCloudClientRobloxRealityNameParam then
		v5 = useLocalization({
			title = {
				"Feature.CloudClient.Label.RobloxRealityEndingSoonV2",
				productName = FStringLuaAppCloudClientRobloxRealityName
			}
		})
	else
		v5 = useLocalization({ title = "Feature.CloudClient.Label.RobloxRealityEndingSoon" })
	end

	local v6

	if v4 == nil or not (v4 > 0) then
		v6 = false
	else
		v6 = v4 <= 60
	end

	React.useEffect(function()
		if v6 and not ref.current then
			ref.current = true
			TransientUIOverlay.displaySnackbar({ kind = "snackbar", title = v5.title }, 7)
		end
	end, { v6, v5.title })

	return nil
end

return RestyleTimeLimitSnackbar
