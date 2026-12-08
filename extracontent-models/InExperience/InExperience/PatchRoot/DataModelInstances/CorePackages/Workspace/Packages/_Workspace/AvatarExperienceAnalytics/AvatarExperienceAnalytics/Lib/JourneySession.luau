local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local defineFastInt = game:DefineFastInt("AXJourneySessionTimeoutMinutes", 30)

local function getLocalUserId()
	local localPlayer = Players.LocalPlayer
	return if localPlayer then localPlayer.UserId else 0
end

local v = {
	now = os.time,
	getUserId = getLocalUserId,
	timeoutSeconds = defineFastInt * 60
}
local v2 = ""
local v3 = 0
local v4 = 0
return {
	createJourneySession = function(data)
		local v5 = ""
		local v6 = 0
		local v7 = 0

		return {
			get = function()
				local now = data.now()
				local userId = data.getUserId()

				if v5 == "" or userId ~= v6 or now - v7 > data.timeoutSeconds then
					v5 = HttpService:GenerateGUID(false)
					v6 = userId
				end

				v7 = now
				return v5
			end
		}
	end,
	get = ({
		get = function()
			local now = v.now()
			local userId = v.getUserId()

			if v2 == "" or userId ~= v3 or now - v4 > v.timeoutSeconds then
				v2 = HttpService:GenerateGUID(false)
				v3 = userId
			end

			v4 = now
			return v2
		end
	}).get
}
