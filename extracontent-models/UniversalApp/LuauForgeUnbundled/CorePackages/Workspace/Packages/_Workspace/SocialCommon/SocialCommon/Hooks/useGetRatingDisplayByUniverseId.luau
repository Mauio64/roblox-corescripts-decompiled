local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/SignalsReact")
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/DataHydration/DataHydrationTypes")
local ExperienceGuidelines = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/DataHydration/ExperienceGuidelines")

local FFlagExperienceGuidelinesRatingDisplayStore = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/DataHydration/FFlagExperienceGuidelinesRatingDisplayStore")

local v5 = { data = Signals.createSignal(nil), status = Signals.createSignal("Ready") }

local function useGetRatingDisplayByUniverseId(p2)
	local v6 = if p2 ~= nil then tonumber(p2) else nil

	local v7 = React.useMemo(function()
		if FFlagExperienceGuidelinesRatingDisplayStore and v6 ~= nil then
			return ExperienceGuidelines.getExperienceGuidelinesStore().getAndFetchRatingDisplay(v6)
		end

		return v5
	end, { v6 })

	local v8 = SignalsReact.useSignalState(v7.data)
	local v9 = SignalsReact.useSignalState(v7.status)
	return if v8 then v8.displayRating else nil, v9
end

return useGetRatingDisplayByUniverseId
