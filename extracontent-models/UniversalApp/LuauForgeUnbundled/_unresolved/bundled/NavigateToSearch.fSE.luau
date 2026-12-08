local CorePackages = game:GetService("CorePackages")

local Dash = require(CorePackages.Packages.Dash)
require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums")

local module2 = require("@luauforge/bundled/fRc")
require("@luauforge/bundled/eoZ")
local searchUuid = require("@luauforge/bundled/eiX").SearchUuid
local ReceivedUserInviteStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/ReceivedUserInviteStatus")
local module4 = require("@luauforge/bundled/fNb")
local module5 = require("@luauforge/bundled/eoY")

local function NavigateToSearch(p2, options)
	return function(object)
		local v5 = searchUuid()
		object:dispatch(ReceivedUserInviteStatus(v5, RobloxAppEnums.SearchTypes.Catalog))

		local sortAndFilters = module2.selectSortAndFilters(object:getState())
		local joined = Dash.join(options or {}, { sortAndFilters = sortAndFilters })

		object:dispatch(module4(v5, joined))

		module5.navigateToSearch(p2, v5, joined)
	end
end

return NavigateToSearch
