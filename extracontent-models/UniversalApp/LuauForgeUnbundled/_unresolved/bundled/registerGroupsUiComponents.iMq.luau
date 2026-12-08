local module = require("@luauforge/bundled/iMr")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local module2 = require("@luauforge/bundled/iMs")
local fFlagSduiMarkdownTextComponentEnabled = module2.FFlagSduiMarkdownTextComponentEnabled
local fFlagGroupForumsDiscoverySdui = module2.FFlagGroupForumsDiscoverySdui
local fFlagEnableGroupHeader = module2.FFlagEnableGroupHeader

local function registerGroupsUiComponents()
	local v5 = {
		[sduiComponentType.MarkdownText] = fFlagSduiMarkdownTextComponentEnabled and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iMt")
			end
		} or nil,
		[sduiComponentType.GroupForumPostPreview] = fFlagGroupForumsDiscoverySdui and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iMz")
			end
		} or nil,
		[sduiComponentType.GroupHeader] = fFlagEnableGroupHeader and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iMC")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerGroupsUiComponents
