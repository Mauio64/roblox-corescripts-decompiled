local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local function useBuildPageImpression(p2, data, p3, items)
	local universeId = if data ~= nil then data.universeId else nil
	local placeId = if data ~= nil then data.placeId else nil
	local sessionId = if data ~= nil then data.sessionId else nil
	local v5 = p3 ~= false
	React.useEffect(function()
		if not v5 then
			return
		end

		local v6 = {
			page = p2,
			isInExperience = game.GameId == 0 and "false" or "true"
		}

		if items ~= nil then
			for k, item in items do
				v6[k] = item
			end
		end

		sendBuildExperienceEvent(
			"PAGE_IMPRESSION",
			{ universeId = universeId, placeId = placeId, conversationId = sessionId },
			v6
		)
	end, { p2, universeId, v5 })
end

return useBuildPageImpression
