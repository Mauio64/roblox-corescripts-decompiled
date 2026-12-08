local catalogSDUICategoryIds = require("@luauforge/bundled/elF").Enums.CatalogSDUICategoryIds

local v5 = {
	[catalogSDUICategoryIds.Avatars:rawValue()] = "Avatars",
	[catalogSDUICategoryIds.Characters:rawValue()] = "Characters",
	[catalogSDUICategoryIds.Body:rawValue()] = "Body",
	[catalogSDUICategoryIds.Clothing:rawValue()] = "Clothing",
	[catalogSDUICategoryIds.Accessories:rawValue()] = "Accessories",
	[catalogSDUICategoryIds.Head:rawValue()] = "Heads",
	[catalogSDUICategoryIds.AllAnimations:rawValue()] = "AllAnimations",
	Recommended = "All",
	Head = "Heads"
}

local function getSduiCategoryTestId(p2)
	return `--avatar-marketplace-category-{v5[p2] or p2}`
end

return getSduiCategoryTestId
