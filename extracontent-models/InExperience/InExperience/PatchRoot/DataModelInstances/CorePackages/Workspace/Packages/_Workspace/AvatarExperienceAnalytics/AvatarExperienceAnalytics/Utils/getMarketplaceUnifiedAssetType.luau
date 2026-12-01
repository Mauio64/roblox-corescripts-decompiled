local parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local UnifiedEventEnums = require(parent.UnifiedEventEnums)

local function getMarketplaceUnifiedAssetType(p)
	if p == nil then
		return nil
	end

	return UnifiedEventEnums.toAssetType((tonumber(p)))
end

return getMarketplaceUnifiedAssetType
