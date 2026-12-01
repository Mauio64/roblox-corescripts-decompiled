local parent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
require(parent.DataHydration.DataHydrationTypes)
local ExperienceGuidelines = require(parent.DataHydration.ExperienceGuidelines)

local FFlagExperienceGuidelinesRatingDisplayStore = require(parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)

local v = { data = Signals.createSignal(nil), status = Signals.createSignal("Ready") }

local function useGetRatingDisplayByUniverseId(p)
	local v2

	if p == nil then
		v2 = nil
	else
		v2 = tonumber(p)
	end

	local v3 = React.useMemo(function()
		if FFlagExperienceGuidelinesRatingDisplayStore and v2 ~= nil then
			return ExperienceGuidelines.getExperienceGuidelinesStore().getAndFetchRatingDisplay(v2)
		end

		return v
	end, { v2 })

	local v4 = SignalsReact.useSignalState(v3.data)
	local v5 = SignalsReact.useSignalState(v3.status)
	local v6

	if v4 then
		v6 = v4.displayRating
	end

	return v6, v5
end

return useGetRatingDisplayByUniverseId
