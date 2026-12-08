local module = require("@luauforge/bundled/iMr")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local function registerGroupSidebarUiComponents()
	local v5 = {
		[sduiComponentType.GroupSidebar] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/iNt")
			end
		},
		[sduiComponentType.GroupSection] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/iNx")
			end
		},
		[sduiComponentType.ExpandableListItem] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/iNz").Component
			end
		}
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerGroupSidebarUiComponents
