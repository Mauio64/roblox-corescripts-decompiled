local module = require("@luauforge/bundled/inY")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local function registerGroupSidebarUiComponents()
	local v5 = {
		[sduiComponentType.GroupSidebar] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/ioj")
			end
		},
		[sduiComponentType.GroupSection] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/ior")
			end
		},
		[sduiComponentType.ExpandableListItem] = {
			getLazyComponent = function()
				return require("@luauforge/bundled/iou")
			end
		}
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerGroupSidebarUiComponents
