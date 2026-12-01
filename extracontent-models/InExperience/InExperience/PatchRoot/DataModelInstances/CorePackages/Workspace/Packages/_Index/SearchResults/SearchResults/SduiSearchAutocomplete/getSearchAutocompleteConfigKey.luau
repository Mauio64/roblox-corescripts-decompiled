local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local function getSearchAutocompleteConfigKey(p: string)
	return string.format(
		"SearchAutocomplete-%s-%s",
		HttpService:UrlEncode(LocalizationService.RobloxLocaleId),
		HttpService:UrlEncode(p)
	)
end

return getSearchAutocompleteConfigKey
