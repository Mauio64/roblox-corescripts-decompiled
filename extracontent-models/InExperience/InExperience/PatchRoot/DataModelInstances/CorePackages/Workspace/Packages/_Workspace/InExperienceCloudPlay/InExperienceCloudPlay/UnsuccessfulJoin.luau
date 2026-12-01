local MemStorageService = game:GetService("MemStorageService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
require(InExperienceCloudPlay.CloudPlayTelemetry)
local UnsuccessfulJoin = {}

function UnsuccessfulJoin.markUnsuccessfulJoin(value)
	MemStorageService:SetItem("CloudPlayUnsuccessfulJoin", value or "true")
end

function UnsuccessfulJoin.consumeUnsuccessfulJoin(): (boolean, nil | boolean | string)
	local item = MemStorageService:GetItem("CloudPlayUnsuccessfulJoin")

	if item == "" then
		return false, nil
	end

	MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")
	return true, item == "cloud" and "cloud" or item == "restyle" and "restyle" or nil
end

return UnsuccessfulJoin
