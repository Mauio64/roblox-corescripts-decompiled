local module = require("@luauforge/bundled/inY")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local module2 = require("@luauforge/bundled/inZ")
local fFlagSduiMarkdownTextComponentEnabled = module2.FFlagSduiMarkdownTextComponentEnabled
local fFlagGroupForumsDiscoverySdui = module2.FFlagGroupForumsDiscoverySdui

local function registerGroupsUiComponents()
	local v5 = {
		[sduiComponentType.MarkdownText] = fFlagSduiMarkdownTextComponentEnabled and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ioa")
			end
		} or nil,
		[sduiComponentType.GroupForumPostPreview] = fFlagGroupForumsDiscoverySdui and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iof")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerGroupsUiComponents
