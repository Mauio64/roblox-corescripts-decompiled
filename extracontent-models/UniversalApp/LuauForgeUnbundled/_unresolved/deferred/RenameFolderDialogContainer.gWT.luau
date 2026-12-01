local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/deferred/gVP")
local module2 = require("@luauforge/deferred/gWU")

local function RenameFolderDialogContainer()
	local v5 = module2()
	return React.createElement(module, v5)
end

return RenameFolderDialogContainer
