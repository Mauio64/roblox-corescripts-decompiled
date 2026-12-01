local module = require("@luauforge/deferred/gWx")

local module2 = require("@luauforge/deferred/gWH")
local module3 = require("@luauforge/deferred/gWJ")

local function FolderNavigationBarContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

return FolderNavigationBarContainer
