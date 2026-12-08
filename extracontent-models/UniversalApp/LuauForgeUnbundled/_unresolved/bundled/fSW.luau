local appPage = require("@luauforge/bundled/fSX").AppPage
local v5 = {
	PageSize = 24,
	["ApiBaseUrl"] = require("@luauforge/bundled/fSY").Url.APIS_URL .. "user-library",
	Path = "/v1/library-page",
	SurfaceKey = appPage.UserLibrary,
	NavigationEntry = {
		Header = "header",
		Categories = "categories",
		Unavailable = "unavailable"
	},
	ViewScopeField = "libraryView",
	SubcategoryScopeField = "subcategory",
	OpeningView = "VIEW_GAMES",
	Views = {
		VIEW_GAMES = true,
		VIEW_AVATARS = true,
		VIEW_AVATAR_ITEMS = true,
		VIEW_SONGS = true
	},
	OpeningViews = { VIEW_GAMES = true, VIEW_AVATARS = true, VIEW_SONGS = true },
	getLibraryConfigKey = function(p2)
		if p2.ownerUserId == nil then
			return "UserLibrary"
		end

		return `UserLibrary/{p2.ownerUserId}`
	end,
	getEntryKey = function(p2, p3)
		return `{p2}_{p3}`
	end
}

function v5.getConfigKey(p2, value, p3)
	local libraryConfigKey = v5.getLibraryConfigKey(p2)

	if value ~= "VIEW_AVATAR_ITEMS" then
		return `{libraryConfigKey}/{string.lower((string.sub(value, 6)))}`
	end

	if p3 then
		return `{libraryConfigKey}/marketplace/{p3}`
	end

	return nil
end

return v5
