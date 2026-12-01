local parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local AvatarExperienceModel = require(parent.AvatarExperienceModel)
local BundleTypeIdStrings = AvatarExperienceModel.Constants.BundleTypeIdStrings
local UnifiedEventEnums = require(parent.UnifiedEventEnums)

local function getMarketplaceUnifiedBundleType(p: string?)
	if p == nil then
		return nil
	end

	return UnifiedEventEnums.toMarketplaceBundleType(tonumber(p) or tonumber(BundleTypeIdStrings[p]))
end

return getMarketplaceUnifiedBundleType
