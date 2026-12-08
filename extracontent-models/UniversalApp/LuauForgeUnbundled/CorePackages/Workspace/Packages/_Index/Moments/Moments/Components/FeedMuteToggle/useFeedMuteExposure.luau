local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local FStringMomentsFeedMuteIxpLayer = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FStringMomentsFeedMuteIxpLayer")
local useIsSettledActiveMoment = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/useIsSettledActiveMoment")

local function useFeedMuteExposure()
	local v5 = useIsSettledActiveMoment()
	local ref = React.useRef(false)

	React.useEffect(function()
		local current = ref.current
		ref.current = v5

		if v5 and not current then
			MomentsCommon.Utils.logMomentsLayerExposure(FStringMomentsFeedMuteIxpLayer)
		end
	end, { v5 })
end

return useFeedMuteExposure
