local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local defineFastInt = game:DefineFastInt("AXJourneySessionTimeoutMinutes", 30)

local function getLocalUserId()
	local localPlayer = Players.LocalPlayer

	if localPlayer then
		return localPlayer.UserId
	end

	return 0
end

local v5 = {
	now = os.time,
	getUserId = getLocalUserId,
	timeoutSeconds = defineFastInt * 60
}
local v6 = ""
local v7 = 0
local v8 = 0
return {
	createJourneySession = function(data)
		local v9 = ""
		local v10 = 0
		local v11 = 0

		return {
			get = function()
				local now = data.now()
				local userId = data.getUserId()

				if v9 == "" or userId ~= v10 or now - v11 > data.timeoutSeconds then
					v9 = HttpService:GenerateGUID(false)
					v10 = userId
				end

				v11 = now
				return v9
			end
		}
	end,
	get = ({
		get = function()
			local now = v5.now()
			local userId = v5.getUserId()

			if v6 == "" or userId ~= v7 or now - v8 > v5.timeoutSeconds then
				v6 = HttpService:GenerateGUID(false)
				v7 = userId
			end

			v8 = now
			return v6
		end
	}).get
}
