local HttpService = game:GetService("HttpService")

local v = nil
local BuildInspirationSession = {}

function BuildInspirationSession.Get(_)
	if v == nil then
		v = HttpService:GenerateGUID(false)
	end

	return v
end

function BuildInspirationSession.Refresh(_)
	local guid = HttpService:GenerateGUID(false)
	v = guid
	return guid
end

return BuildInspirationSession
