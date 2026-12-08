local module = require("@luauforge/bundled/fST")
local module2 = require("@luauforge/bundled/fSV")
local module3 = require("@luauforge/bundled/fTd")

local module4 = require("@luauforge/bundled/fSW")
local module5 = require("@luauforge/bundled/fTe")

local getSduiClientPageScope = module2.getSduiClientPageScope
local usePageScopeRef = module2.usePageScopeRef

local function isTabView(value): boolean
	return typeof(value) == "string" and module4.Views[value] == true
end

local function useLibraryView(p2, p3)
	local libraryConfigKey = module4.getLibraryConfigKey(p2)

	local v5 = usePageScopeRef(libraryConfigKey)

	module.useMemo(function()
		v5.set(module4.ViewScopeField, p3)
		v5.set(module4.SubcategoryScopeField, nil)
	end, { v5, p3 })

	local v6 = module3.useSignalState(v5.getSignal(module4.ViewScopeField))
	local v7 = typeof(v6) == "string" and module4.Views[v6] == true

	if not v7 then
		v6 = p3
	end

	local v8 = module3.useSignalState(v5.getSignal(module4.SubcategoryScopeField))

	if typeof(v8) ~= "string" or v8 == "" then
		v8 = nil
	end

	local configKey = module4.getConfigKey(p2, v6, v8)
	return {
		view = v6,
		subcategory = v8,
		libraryConfigKey = libraryConfigKey,
		configKey = configKey,
		listPageTimer = module5(p2, v6, v8, configKey)
	}
end

return useLibraryView
