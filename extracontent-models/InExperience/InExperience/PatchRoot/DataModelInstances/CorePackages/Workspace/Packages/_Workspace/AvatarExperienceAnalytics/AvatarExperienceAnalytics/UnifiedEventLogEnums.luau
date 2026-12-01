local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local UnifiedEventEnums = require(AvatarExperienceAnalytics.Parent.UnifiedEventEnums)

return {
	MarketplaceUnifiedAction = UnifiedEventEnums.MarketplaceUnifiedAction,
	MarketplaceUnifiedActionNumbers = UnifiedEventEnums.MarketplaceUnifiedActionNumbers,
	MarketplaceUnifiedItemType = UnifiedEventEnums.MarketplaceUnifiedItemType,
	MarketplaceLookType = UnifiedEventEnums.MarketplaceLookType,
	MarketplaceTimedOption = UnifiedEventEnums.MarketplaceTimedOption,
	Sort = UnifiedEventEnums.MarketplaceSorts,
	FiltersSalesType = UnifiedEventEnums.MarketplaceFiltersSalesType,
	FiltersCreators = UnifiedEventEnums.MarketplaceFiltersCreators,
	FiltersPrice = UnifiedEventEnums.MarketplaceFiltersPrice,
	FiltersUnavailableItems = UnifiedEventEnums.MarketplaceFiltersUnavailableItems,
	WidgetUiTreatment = UnifiedEventEnums.WidgetUiTreatment
}
