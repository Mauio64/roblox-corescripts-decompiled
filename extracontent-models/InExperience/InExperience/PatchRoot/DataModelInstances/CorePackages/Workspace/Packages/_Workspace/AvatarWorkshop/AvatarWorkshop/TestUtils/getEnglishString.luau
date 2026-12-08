local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local InExperienceLocales = require(parent.InExperienceLocales)
local enus = InExperienceLocales.Localization.new("en-us")

local function getEnglishString(p: string, p2)
	return enus:Format(p, p2)
end

return getEnglishString
