local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local MomentsCommon = require(parent.MomentsCommon)
local React = require(parent.React)

local FStringMomentsFeedMuteIxpLayer = require(Moments.Flags.FStringMomentsFeedMuteIxpLayer)
local useIsSettledActiveMoment = require(script.Parent.useIsSettledActiveMoment)

local function useFeedMuteExposure()
	local current2 = useIsSettledActiveMoment()
	local ref = React.useRef(false)

	React.useEffect(function()
		local current = ref.current
		ref.current = current2

		if current2 and not current then
			MomentsCommon.Utils.logMomentsLayerExposure(FStringMomentsFeedMuteIxpLayer)
		end
	end, { current2 })
end

return useFeedMuteExposure
