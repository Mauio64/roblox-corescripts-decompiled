local FFlagMomentsCreatorFollowPreference = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorFollowPreference")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")

return {
	createNoopTelemetry = function()
		return {
			logView = function(p2, p3) end,
			logAction = function(p2, p3, p4): nil
				return nil
			end,
			logPreference = FFlagMomentsCreatorFollowPreference and function(p2, p3) end or nil
		}
	end,
	createRecordingTelemetry = function()
		local v5 = {}
		local v6 = {}
		local v7 = FFlagMomentsCreatorFollowPreference and {} or nil

		return {
			views = v5,
			actions = v6,
			preferences = v7,
			logView = function(p2, p3)
				table.insert(v5, { attribution = p2, info = p3 })
			end,
			logAction = function(p2, p3, p4): nil
				table.insert(v6, { actionType = p2, attribution = p3, payload = p4 })

				return nil
			end,
			logPreference = FFlagMomentsCreatorFollowPreference and function(p2, p3)
				table.insert(assert(v7, "Expected preference records when preferences are enabled"), {
					preferenceType = p2,
					attribution = p3
				})
			end or nil
		}
	end
}
