local MemStorageService = game:GetService("MemStorageService")

require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/CloudPlayTelemetry")

return {
	markUnsuccessfulJoin = function(value)
		MemStorageService:SetItem("CloudPlayUnsuccessfulJoin", value or "true")
	end,
	consumeUnsuccessfulJoin = function(): (boolean, nil | boolean | string)
		local item = MemStorageService:GetItem("CloudPlayUnsuccessfulJoin")

		if item == "" then
			return false, nil
		end

		MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")
		return true, item == "cloud" and "cloud" or item == "restyle" and "restyle" or nil
	end
}
