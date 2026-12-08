local Moments = script:FindFirstAncestor("Moments")

local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
require(script.Parent.FeedTypes)
local FeedTelemetry = {}

function FeedTelemetry.createNoopTelemetry()
	return {
		logView = function(_, _) end,
		logAction = function(_, _, _): nil
			return nil
		end,
		logPreference = FFlagMomentsCreatorFollowPreference and function(_, _) end or nil
	}
end

function FeedTelemetry.createRecordingTelemetry()
	local views = {}
	local actions = {}
	local preferences = FFlagMomentsCreatorFollowPreference and {} or nil

	return {
		views = views,
		actions = actions,
		preferences = preferences,
		logView = function(attribution, info)
			table.insert(views, { attribution = attribution, info = info })
		end,
		logAction = function(actionType, attribution, payload): nil
			table.insert(actions, {
				actionType = actionType,
				attribution = attribution,
				payload = payload
			})

			return nil
		end,
		logPreference = FFlagMomentsCreatorFollowPreference and function(preferenceType, attribution)
			table.insert(assert(preferences, "Expected preference records when preferences are enabled"), {
				preferenceType = preferenceType,
				attribution = attribution
			})
		end or nil
	}
end

return FeedTelemetry
