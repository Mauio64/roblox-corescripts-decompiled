local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local parent = MomentsCommon.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local SharedFlags = require(parent.SharedFlags)
local Loggers = require(parent.Loggers)
local v = Loggers.Logger:new("Moments.Gating")

local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local defineFastFlag = game:DefineFastFlag("DebugMomentsGating", false)
local FFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled

local GetMomentsCapabilities = require(MomentsCommon.Stores.GetMomentsCapabilities)
local getIsSupportedOnPlatform

if FFlagFlyoutRemoveMomentsForArgoEnabled then
	getIsSupportedOnPlatform = require(MomentsCommon.Utils.getIsSupportedOnPlatform)
else
	getIsSupportedOnPlatform = nil
end

local function useMomentsGating()
	local isMasterEnabled = FFlagEnableArgus

	local momentsCapabilities = GetMomentsCapabilities(false)
	local isAmpPolicyEnabled = useSignalState(momentsCapabilities.getHasMomentsAccess)
	local v2 = useSignalState(momentsCapabilities.getIsInfluencerContentEnabled)

	local v3 = useSignalState(momentsCapabilities.getCanCreateMoments)
	local isSupportedOnPlatform

	if FFlagFlyoutRemoveMomentsForArgoEnabled then
		isSupportedOnPlatform = getIsSupportedOnPlatform()
	else
		isSupportedOnPlatform = false
	end

	local v4 = isMasterEnabled and isAmpPolicyEnabled

	local v5 = React.useMemo(function()
		return {
			isMasterEnabled = isMasterEnabled,
			isAmpPolicyEnabled = isAmpPolicyEnabled,
			isMomentsEnabled = v4,
			isSupportedOnPlatform = isSupportedOnPlatform,
			isFlyoutEntryEnabled = v4,
			isTabEnabled = FFlagArgoEnableMoments and v4,
			isCreationEnabled = v4 and v3,
			platformIntegrationEnabled = v4,
			influencerUploadsEnabled = v4 and v2
		}
	end, {
		isMasterEnabled,
		isAmpPolicyEnabled,
		v4,
		isSupportedOnPlatform,
		isAmpPolicyEnabled,
		v2,
		v3
	})

	React.useEffect(function()
		if not defineFastFlag then
			return
		end

		v:debug(
			"Moments.Gating master={} ampPolicy={} moments={} supportedOnPlatform={} platformIntegration={} influencerUploads={} creation={} flyout={} tab={} forceAll={}",
			tostring(v5.isMasterEnabled),
			tostring(v5.isAmpPolicyEnabled),
			tostring(v5.isMomentsEnabled),
			tostring(v5.isSupportedOnPlatform),
			tostring(v5.platformIntegrationEnabled),
			tostring(v5.influencerUploadsEnabled),
			tostring(v5.isCreationEnabled),
			tostring(v5.isFlyoutEntryEnabled),
			tostring(v5.isTabEnabled),
			(tostring(FFlagArgoEnableMoments))
		)
	end, { defineFastFlag, v5 })

	return v5
end

return useMomentsGating
