local UnifiedEventEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/UnifiedEventEnums")

local function getMarketplaceUnifiedAssetType(p2)
	if p2 == nil then
		return nil
	end

	return UnifiedEventEnums.toAssetType((tonumber(p2)))
end

return getMarketplaceUnifiedAssetType
