local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local getAutocompleteLocale = require(AvatarExperienceSearch.Utils.getAutocompleteLocale)
local SharedFlags = require(parent.SharedFlags)
local FStringApisCdnUrl = SharedFlags.FStringApisCdnUrl
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FStringAXUnifiedAutocompleteVariant = AvatarExperienceFlags.FStringAXUnifiedAutocompleteVariant

return function(callback, p)
	local v = string.format("%sunified-autocomplete-service/v2/%s/suggest", FStringApisCdnUrl, "avatar")

	local autocompleteLocale = getAutocompleteLocale(LocalizationService.RobloxLocaleId)

	local v2 = "?prefix=" .. HttpService:UrlEncode(p) .. "&locale=" .. HttpService:UrlEncode(autocompleteLocale)

	if FStringAXUnifiedAutocompleteVariant ~= "" then
		v2 ..= "&variant=" .. HttpService:UrlEncode(FStringAXUnifiedAutocompleteVariant)
	end

	return callback(v .. v2, "GET", { timeout = 5000 })
end
