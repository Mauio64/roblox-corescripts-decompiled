local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local Localization = require(parent.Localization)
local LocalizationContext = Localization.LocalizationContext

local function getAutocompleteLocale(p: string?)
	local v

	if p then
		v = LocalizationContext.getBaseLanguage(p)
	end

	if v == nil or v == "en" then
		return "en"
	end

	return v .. ",en"
end

return getAutocompleteLocale
