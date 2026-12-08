local catalogSDUICategoryIds = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Enums.CatalogSDUICategoryIds
local module = require("@luauforge/bundled/ekw")

local v5 = {
	[catalogSDUICategoryIds.Avatars:rawValue()] = "Avatars",
	[catalogSDUICategoryIds.Characters:rawValue()] = "Characters",
	[catalogSDUICategoryIds.Body:rawValue()] = "Body",
	[catalogSDUICategoryIds.Clothing:rawValue()] = "Clothing",
	[catalogSDUICategoryIds.Accessories:rawValue()] = "Accessories",
	[catalogSDUICategoryIds.Head:rawValue()] = "Heads",
	[catalogSDUICategoryIds.AllAnimations:rawValue()] = "AllAnimations"
}

local function isStaticCatalogCategoryId(p2): boolean
	for k, v6 in module() do
		if tostring(v6.Id) == p2 then
			return true
		end
	end

	return false
end

local function getCategoryTestId(p2, p3, p4)
	if p3 then
		return `avatar-editor-category-{p2.Name}`
	end

	if not p4 or p2.Id == nil then
		return `avatar-marketplace-category-{p2.Name}`
	end

	local id = tostring(p2.Id)
	local v6 = v5[id]

	if v6 then
		return `avatar-marketplace-category-{v6}`
	end

	local flag = true
	local flag2

	for k, v7 in module() do
		if tostring(v7.Id) == id then
			flag2 = true
			flag = false
			break
		end
	end

	if flag then
		flag2 = false
	end

	if flag2 then
		return `avatar-marketplace-category-{p2.Name}`
	end

	return `avatar-marketplace-category-{id}`
end

return getCategoryTestId
