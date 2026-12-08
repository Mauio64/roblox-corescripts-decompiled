local module = require("@luauforge/bundled/dFe")
local module2 = require("@luauforge/bundled/dDj")
local module3 = require("@luauforge/bundled/dDJ")
local collectionHeader = require("@luauforge/bundled/dFx").CollectionHeader
local searchSourceEvent = require("@luauforge/bundled/dDt").SearchSourceEvent
require("@luauforge/bundled/dFm")

local fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require("@luauforge/bundled/dDQ").FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

local module4 = require("@luauforge/bundled/dGj")

local function SearchSelectionTypeHeader(props)
	local v5 = module.useContext(module4)

	module3.assert(v5 ~= nil, "Using selection header component outside of SearchTypeSelection context")

	if not v5 then
		return nil
	end

	local selections = v5.selections or {}

	local v6 = module2.List.filter(selections, function(p2)
		return p2 and p2.name == props.selectionType
	end)[1]

	module3.assert(v6 ~= nil, "Trying to navigate to non existing selection")

	if not v6 then
		return nil
	end

	local createElement = module.createElement
	local v8 = {
		LayoutOrder = props.LayoutOrder,
		title = v6.text,
		onActivate = function()
			if v6.onActivated then
				v6.onActivated(searchSourceEvent.SeeAll)
			end
		end,
		menuItems = 0
	}
	local v9 = if fFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then props.menuItems else nil
	v8.menuItems = v9
	return createElement(collectionHeader, v8)
end

return SearchSelectionTypeHeader
