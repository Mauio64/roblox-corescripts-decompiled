local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local function applyPreBuildFilters(data, items)
	local v = {
		humanoidDescription = data.humanoidDescription:Clone(),
		rigType = data.rigType,
		gearId = data.gearId
	}

	for _, item in items do
		v = item(v)
	end

	return v
end

return applyPreBuildFilters
