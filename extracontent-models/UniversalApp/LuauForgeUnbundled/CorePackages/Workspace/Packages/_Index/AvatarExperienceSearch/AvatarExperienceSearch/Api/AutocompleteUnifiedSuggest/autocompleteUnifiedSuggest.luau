local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local getAutocompleteLocale = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/getAutocompleteLocale")
local fStringApisCdnUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/SharedFlags").FStringApisCdnUrl
local fStringAXUnifiedAutocompleteVariant = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags").FStringAXUnifiedAutocompleteVariant

return function(callback, p2)
	local v5 = string.format("%sunified-autocomplete-service/v2/%s/suggest", fStringApisCdnUrl, "avatar")

	local v6 = getAutocompleteLocale(LocalizationService.RobloxLocaleId)

	local v7 = "?prefix=" .. HttpService:UrlEncode(p2) .. "&locale=" .. HttpService:UrlEncode(v6)

	if fStringAXUnifiedAutocompleteVariant ~= "" then
		v7 ..= "&variant=" .. HttpService:UrlEncode(fStringAXUnifiedAutocompleteVariant)
	end

	return callback(v5 .. v7, "GET", { timeout = 5000 })
end
