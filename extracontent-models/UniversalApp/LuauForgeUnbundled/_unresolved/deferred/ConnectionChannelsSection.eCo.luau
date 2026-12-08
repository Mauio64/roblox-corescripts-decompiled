local module = require("@luauforge/deferred/eAM")

local module2 = require("@luauforge/deferred/eBe")

local module3 = require("@luauforge/deferred/eCp")
local module4 = require("@luauforge/deferred/eCr")
local module5 = require("@luauforge/deferred/eCv")
local module6 = require("@luauforge/deferred/eCw")
local module7 = require("@luauforge/deferred/eCA")
local module8 = require("@luauforge/deferred/eCC")
local module9 = require("@luauforge/deferred/eDP")

local fFlagAFPConnectionsChannelsHeader = require("@luauforge/deferred/eBa").FFlagAFPConnectionsChannelsHeader

local v5 = {
	{ component = module6 },
	{ component = module7 }
}

if require("@luauforge/deferred/eBa").FFlagEnableSchoolEntry then
	table.insert(v5, { component = module8 })
end

local count = #v5

local function ConnectionChannelsSection(p2)
	local v6 = module2()

	local layoutOrder = p2.layoutOrder
	local navigateToLuaAppPages = p2.navigateToLuaAppPages

	local v7, v8 = module9(count)

	local v9 = module.useCallback(function(p3, p4, p5)
		return module.createElement(p3.component, {
			component = module5,
			componentUIProps = {
				layoutOrder = p4,
				itemSize = p5,
				onVisibilityChange = function(p6)
					v7(p4, p6)
				end
			},
			fireAnalyticsEvent = v6,
			navigateToLuaAppPages = p2.navigateToLuaAppPages
		}), "Item"
	end, { v6, navigateToLuaAppPages, v7 })

	if v8 then
		return nil
	end

	local createElement = module.createElement
	local v11 = {
		layoutOrder = layoutOrder,
		items = v5,
		contextualInfoHeight = 25,
		renderItem = v9,
		headerComponent = 0
	}

	local v12 = if fFlagAFPConnectionsChannelsHeader then module.createElement(module4) else nil
	v11.headerComponent = v12
	return createElement(module3, v11)
end

return ConnectionChannelsSection
