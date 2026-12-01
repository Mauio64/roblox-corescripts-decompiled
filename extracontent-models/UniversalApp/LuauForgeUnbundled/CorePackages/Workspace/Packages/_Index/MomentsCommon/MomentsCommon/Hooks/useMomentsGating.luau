local React = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/React")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/SignalsReact").useSignalState
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/SharedFlags")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/Loggers").Logger:new("Moments.Gating")

local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local defineFastFlag = game:DefineFastFlag("DebugMomentsGating", false)
local fFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled

local GetMomentsCapabilities = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Stores/GetMomentsCapabilities")

local v6 = if fFlagFlyoutRemoveMomentsForArgoEnabled then require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Utils/getIsSupportedOnPlatform") else nil

local function useMomentsGating()
	local v7 = fFlagEnableArgus

	local v8 = GetMomentsCapabilities(false)
	local v9 = useSignalState(v8.getHasMomentsAccess)
	local v10 = useSignalState(v8.getIsInfluencerContentEnabled)

	local v11 = useSignalState(v8.getCanCreateMoments)

	local v12 = if fFlagFlyoutRemoveMomentsForArgoEnabled then v6() else false
	local v13 = v7 and v9

	local v14 = React.useMemo(function()
		return {
			isMasterEnabled = v7,
			isAmpPolicyEnabled = v9,
			isMomentsEnabled = v13,
			isSupportedOnPlatform = v12,
			isFlyoutEntryEnabled = v13,
			isTabEnabled = fFlagArgoEnableMoments and v13,
			isCreationEnabled = v13 and v11,
			platformIntegrationEnabled = v13,
			influencerUploadsEnabled = v13 and v10
		}
	end, { v7, v9, v13, v12, v9, v10, v11 })

	React.useEffect(function()
		if not defineFastFlag then
			return
		end

		v5:debug(
			"Moments.Gating master={} ampPolicy={} moments={} supportedOnPlatform={} platformIntegration={} influencerUploads={} creation={} flyout={} tab={} forceAll={}",
			tostring(v14.isMasterEnabled),
			tostring(v14.isAmpPolicyEnabled),
			tostring(v14.isMomentsEnabled),
			tostring(v14.isSupportedOnPlatform),
			tostring(v14.platformIntegrationEnabled),
			tostring(v14.influencerUploadsEnabled),
			tostring(v14.isCreationEnabled),
			tostring(v14.isFlyoutEntryEnabled),
			tostring(v14.isTabEnabled),
			(tostring(fFlagArgoEnableMoments))
		)
	end, { defineFastFlag, v14 })

	return v14
end

return useMomentsGating
