local parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent

local Foundation = require(parent.Foundation)

local IconName = Foundation.Enums.IconName

local function getFoundationIconName(p: string?)
	return p and IconName[p] or nil
end

return getFoundationIconName
