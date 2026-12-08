local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local function createExperienceAvatarSupportFilter(p)
	return function(data)
		return {
			humanoidDescription = data.humanoidDescription,
			rigType = p or data.rigType,
			gearId = data.gearId
		}
	end
end

return createExperienceAvatarSupportFilter
